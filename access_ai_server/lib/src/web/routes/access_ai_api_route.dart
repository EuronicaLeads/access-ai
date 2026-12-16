import 'dart:convert';
import 'package:access_ai_server/src/access_ai/access_ai_endpoint.dart';
import 'package:serverpod/serverpod.dart';

class _JsonResponseWidget extends JsonWidget {
  _JsonResponseWidget(Object data) : super(object: data);
}

class SimplifyApiRoute extends WidgetRoute {
  final _endpoint = AccessAiEndpoint();

  @override
  Future<WebWidget> build(Session session, Request request) async {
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

      return _JsonResponseWidget(result.toJson());
    } catch (e) {
      return _JsonResponseWidget({'error': e.toString()});
    }
  }
}

class HistoryApiRoute extends WidgetRoute {
  final _endpoint = AccessAiEndpoint();

  @override
  Future<WebWidget> build(Session session, Request request) async {
    final items = await _endpoint.getHistory(session, limit: 20);
    return _JsonResponseWidget(items.map((e) => e.toJson()).toList());
  }
}

class DeleteApiRoute extends WidgetRoute {
  final _endpoint = AccessAiEndpoint();

  @override
  Future<WebWidget> build(Session session, Request request) async {
    try {
      final bodyStr = await request.readAsString();
      final body = bodyStr.trim().isEmpty
          ? <String, dynamic>{}
          : jsonDecode(bodyStr) as Map<String, dynamic>;
      final id = int.tryParse((body['id'] ?? '').toString());
      if (id == null) {
        return _JsonResponseWidget({'deleted': false, 'error': 'Invalid id'});
      }
      final deleted = await _endpoint.deleteHistory(session, id);
      return _JsonResponseWidget({'deleted': deleted});
    } catch (e) {
      return _JsonResponseWidget({'deleted': false, 'error': e.toString()});
    }
  }
}
