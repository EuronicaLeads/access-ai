import 'dart:async';
import 'dart:convert';
import 'package:access_ai_server/src/access_ai/access_ai_endpoint.dart';
import 'package:serverpod/serverpod.dart';

class SimplifyApiRoute extends Route {
  SimplifyApiRoute() : super(methods: {Method.post});
  final _endpoint = AccessAiEndpoint();

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    try {
      final bodyStr = await request.readAsString();
      final body = bodyStr.trim().isEmpty
          ? <String, dynamic>{}
          : jsonDecode(bodyStr) as Map<String, dynamic>;

      final text = (body['text'] ?? '').toString();
      final language = (body['language'] ?? 'English').toString();
      final category = (body['category'] ?? 'General').toString();
      final readingLevel = (body['readingLevel'] ?? 'Simple').toString();

      final result = await _endpoint.simplify(
        session,
        text,
        language,
        category,
        readingLevel,
      );

      return Response.ok(
        body: Body.fromString(
          jsonEncode(result.toJson()),
          mimeType: MimeType.json,
        ),
      );
    } catch (e) {
      return Response.badRequest(
        body: Body.fromString(
          jsonEncode({'error': e.toString()}),
          mimeType: MimeType.json,
        ),
      );
    }
  }
}

class HistoryApiRoute extends Route {
  final _endpoint = AccessAiEndpoint();

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    final items = await _endpoint.getHistory(session, limit: 20);
    return Response.ok(
      body: Body.fromString(
        jsonEncode(items.map((e) => e.toJson()).toList()),
        mimeType: MimeType.json,
      ),
    );
  }
}

class DeleteApiRoute extends Route {
  DeleteApiRoute() : super(methods: {Method.post});
  final _endpoint = AccessAiEndpoint();

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    try {
      final bodyStr = await request.readAsString();
      final body = bodyStr.trim().isEmpty
          ? <String, dynamic>{}
          : jsonDecode(bodyStr) as Map<String, dynamic>;
      final id = int.tryParse((body['id'] ?? '').toString());
      if (id == null) {
        return Response.badRequest(
          body: Body.fromString(
            jsonEncode({'deleted': false, 'error': 'Invalid id'}),
            mimeType: MimeType.json,
          ),
        );
      }
      final deleted = await _endpoint.deleteHistory(session, id);
      return Response.ok(
        body: Body.fromString(
          jsonEncode({'deleted': deleted}),
          mimeType: MimeType.json,
        ),
      );
    } catch (e) {
      return Response.badRequest(
        body: Body.fromString(
          jsonEncode({'deleted': false, 'error': e.toString()}),
          mimeType: MimeType.json,
        ),
      );
    }
  }
}
