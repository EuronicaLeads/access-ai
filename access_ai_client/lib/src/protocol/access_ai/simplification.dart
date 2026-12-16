/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A simplified document/text record stored in PostgreSQL for AccessAI.
abstract class Simplification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Simplification._({
    this.id,
    required this.originalText,
    required this.simplifiedSummary,
    required this.actionSteps,
    required this.language,
    required this.category,
    required this.readingLevel,
    required this.createdAt,
  });

  factory Simplification({
    int? id,
    required String originalText,
    required String simplifiedSummary,
    required String actionSteps,
    required String language,
    required String category,
    required String readingLevel,
    required DateTime createdAt,
  }) = _SimplificationImpl;

  factory Simplification.fromJson(Map<String, dynamic> jsonSerialization) {
    return Simplification(
      id: jsonSerialization['id'] as int?,
      originalText: jsonSerialization['originalText'] as String,
      simplifiedSummary: jsonSerialization['simplifiedSummary'] as String,
      actionSteps: jsonSerialization['actionSteps'] as String,
      language: jsonSerialization['language'] as String,
      category: jsonSerialization['category'] as String,
      readingLevel: jsonSerialization['readingLevel'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// The original complex input text.
  String originalText;

  /// Plain-language summary generated for accessibility.
  String simplifiedSummary;

  /// Numbered action steps extracted from the text.
  String actionSteps;

  /// Target language (e.g. English, Hindi, Hinglish, Spanish).
  String language;

  /// Document category (Civic, Medical, Legal, Education, General).
  String category;

  /// Reading level (Simple, Ultra-Simple).
  String readingLevel;

  /// Timestamp when the simplification was created.
  DateTime createdAt;

  /// Returns a shallow copy of this [Simplification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Simplification copyWith({
    int? id,
    String? originalText,
    String? simplifiedSummary,
    String? actionSteps,
    String? language,
    String? category,
    String? readingLevel,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Simplification',
      if (id != null) 'id': id,
      'originalText': originalText,
      'simplifiedSummary': simplifiedSummary,
      'actionSteps': actionSteps,
      'language': language,
      'category': category,
      'readingLevel': readingLevel,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Simplification',
      if (id != null) 'id': id,
      'originalText': originalText,
      'simplifiedSummary': simplifiedSummary,
      'actionSteps': actionSteps,
      'language': language,
      'category': category,
      'readingLevel': readingLevel,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SimplificationImpl extends Simplification {
  _SimplificationImpl({
    int? id,
    required String originalText,
    required String simplifiedSummary,
    required String actionSteps,
    required String language,
    required String category,
    required String readingLevel,
    required DateTime createdAt,
  }) : super._(
         id: id,
         originalText: originalText,
         simplifiedSummary: simplifiedSummary,
         actionSteps: actionSteps,
         language: language,
         category: category,
         readingLevel: readingLevel,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Simplification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Simplification copyWith({
    Object? id = _Undefined,
    String? originalText,
    String? simplifiedSummary,
    String? actionSteps,
    String? language,
    String? category,
    String? readingLevel,
    DateTime? createdAt,
  }) {
    return Simplification(
      id: id is int? ? id : this.id,
      originalText: originalText ?? this.originalText,
      simplifiedSummary: simplifiedSummary ?? this.simplifiedSummary,
      actionSteps: actionSteps ?? this.actionSteps,
      language: language ?? this.language,
      category: category ?? this.category,
      readingLevel: readingLevel ?? this.readingLevel,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
