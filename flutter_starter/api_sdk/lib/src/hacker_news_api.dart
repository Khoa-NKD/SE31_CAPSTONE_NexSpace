import 'package:api_sdk/src/api_client.dart';
import 'package:api_sdk/src/api_config.dart';
import 'package:api_sdk/src/api_exception.dart';

/// Raw endpoints of the public Hacker News API (no key required).
/// Returns plain JSON maps; turning them into models is `shared`'s job.
class HackerNewsApi {
  HackerNewsApi({ApiClient? client})
    : _client = client ?? ApiClient(baseUrl: ApiConfig.hackerNewsBaseUrl);

  final ApiClient _client;

  Future<List<int>> fetchTopStoryIds() async {
    final json = await _client.getJson('/topstories.json');
    if (json is! List) {
      throw const ResponseFormatException('Expected a JSON list of story ids');
    }
    return List.unmodifiable(json.whereType<int>());
  }

  /// Returns `null` when the item does not exist.
  Future<Map<String, Object?>?> fetchItem(int id) async {
    final json = await _client.getJson('/item/$id.json');
    if (json == null) return null;
    if (json is! Map<String, Object?>) {
      throw ResponseFormatException('Expected a JSON object for item $id');
    }
    return json;
  }

  void close() => _client.close();
}
