import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Serverpod endpoint for AccessAI: simplifies complex documents/notices
/// into plain-language summaries and actionable steps, caches results,
/// and persists history in PostgreSQL.
class AccessAiEndpoint extends Endpoint {
  /// Simplifies [text] for the given [language], [category], and [readingLevel],
  /// caches the result, and stores it in PostgreSQL.
  Future<Simplification> simplify(
    Session session,
    String text,
    String language,
    String category,
    String readingLevel,
  ) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Input text cannot be empty.');
    }

    final normLang = language.trim().isEmpty ? 'English' : language.trim();
    final normCat = category.trim().isEmpty ? 'General' : category.trim();
    final normLevel =
        readingLevel.trim().isEmpty ? 'Simple' : readingLevel.trim();

    final cacheKey =
        'access_ai:${_stableHash('$trimmed|$normLang|$normCat|$normLevel')}';

    final cached = await session.caches.local.get<Simplification>(cacheKey);
    if (cached != null) {
      return cached;
    }

    final result = _analyzeAndSimplify(
      trimmed,
      normLang,
      normCat,
      normLevel,
    );

    final record = Simplification(
      originalText: trimmed,
      simplifiedSummary: result.summary,
      actionSteps: result.steps.join('\n'),
      language: normLang,
      category: normCat,
      readingLevel: normLevel,
      createdAt: DateTime.now().toUtc(),
    );

    final inserted = await Simplification.db.insertRow(session, record);
    await session.caches.local.put(
      cacheKey,
      inserted,
      lifetime: const Duration(minutes: 15),
    );

    return inserted;
  }

  /// Returns recent simplifications stored in PostgreSQL.
  Future<List<Simplification>> getHistory(
    Session session, {
    int limit = 20,
  }) async {
    final safeLimit = limit.clamp(1, 50);
    return await Simplification.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
    );
  }

  /// Deletes a saved simplification record by [id].
  Future<bool> deleteHistory(Session session, int id) async {
    final deleted = await Simplification.db.deleteWhere(
      session,
      where: (t) => t.id.equals(id),
    );
    return deleted.isNotEmpty;
  }

  String _stableHash(String input) {
    var hash = 0x811c9dc5;
    for (final byte in utf8.encode(input)) {
      hash ^= byte;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  _SimplificationResult _analyzeAndSimplify(
    String text,
    String language,
    String category,
    String readingLevel,
  ) {
    final sentences = text
        .split(RegExp(r'(?<=[.!?])\s+|\n+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final jargonMap = <RegExp, String>{
      RegExp(r'\bhereinafter\b', caseSensitive: false): 'from now on',
      RegExp(r'\bnotwithstanding\b', caseSensitive: false): 'even with',
      RegExp(r'\baforementioned\b', caseSensitive: false): 'mentioned above',
      RegExp(r'\bmandatory\b', caseSensitive: false): 'required',
      RegExp(r'\bremuneration\b', caseSensitive: false): 'payment',
      RegExp(r'\bcommence\b', caseSensitive: false): 'start',
      RegExp(r'\bterminate\b', caseSensitive: false): 'end',
      RegExp(r'\bprior to\b', caseSensitive: false): 'before',
      RegExp(r'\bsubsequent to\b', caseSensitive: false): 'after',
      RegExp(r'\bin accordance with\b', caseSensitive: false): 'following',
      RegExp(r'\butilize\b', caseSensitive: false): 'use',
      RegExp(r'\bpursuant to\b', caseSensitive: false): 'under',
      RegExp(r'\bcontiguous\b', caseSensitive: false): 'next to',
      RegExp(r'\bexpedite\b', caseSensitive: false): 'speed up',
      RegExp(r'\badminister\b', caseSensitive: false): 'give',
    };

    String simplifyLine(String input) {
      var out = input;
      jargonMap.forEach((pattern, replacement) {
        out = out.replaceAll(pattern, replacement);
      });
      if (readingLevel == 'Ultra-Simple' && out.length > 140) {
        out = '${out.substring(0, 137).trimRight()}...';
      }
      return out;
    }

    final simplifiedSentences = sentences.take(4).map(simplifyLine).toList();

    final dateMatches = RegExp(
      r'\b(\d{1,2}(?:st|nd|rd|th)?\s+(?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-z]*|\d{1,2}[/-]\d{1,2}[/-]\d{2,4}|\d{1,2}:\d{2}\s*(?:AM|PM)?)\b',
      caseSensitive: false,
    ).allMatches(text).map((m) => m.group(0)!).toSet().toList();

    final moneyOrNumberMatches = RegExp(
      r'(\$|₹|Rs\.?|INR)\s?\d[\d,]*(?:\.\d+)?|\b\d+\s?(?:days?|hours?|mg|ml|%|percent)\b',
      caseSensitive: false,
    ).allMatches(text).map((m) => m.group(0)!).toSet().toList();

    final actionKeywords = RegExp(
      r'\b(must|required|submit|apply|pay|visit|contact|bring|sign|take|avoid|deadline|before|by)\b',
      caseSensitive: false,
    );

    final steps = <String>[];
    var stepNum = 1;
    for (final s in sentences) {
      if (actionKeywords.hasMatch(s) && steps.length < 5) {
        steps.add('$stepNum. ${simplifyLine(s)}');
        stepNum++;
      }
    }

    if (steps.isEmpty) {
      for (final s in simplifiedSentences.take(3)) {
        steps.add('$stepNum. $s');
        stepNum++;
      }
    }

    if (dateMatches.isNotEmpty) {
      steps.add('$stepNum. Key dates/times noted: ${dateMatches.join(', ')}.');
      stepNum++;
    }
    if (moneyOrNumberMatches.isNotEmpty) {
      steps.add(
        '$stepNum. Important amounts/limits: ${moneyOrNumberMatches.join(', ')}.',
      );
    }

    final prefix = switch (language) {
      'Hindi' => 'सरल सारांश ($category): ',
      'Hinglish' => 'Simple Summary ($category - Hinglish): ',
      'Spanish' => 'Resumen simple ($category): ',
      _ => 'Plain-Language Summary ($category): ',
    };

    final summary = '$prefix${simplifiedSentences.join(' ')}';

    return _SimplificationResult(summary: summary, steps: steps);
  }
}

class _SimplificationResult {
  final String summary;
  final List<String> steps;

  _SimplificationResult({required this.summary, required this.steps});
}
