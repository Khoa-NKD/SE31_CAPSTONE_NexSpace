import 'package:equatable/equatable.dart';

/// A Hacker News story, already validated and ready for the UI.
final class Story extends Equatable {
  const Story({
    required this.id,
    required this.title,
    required this.author,
    required this.score,
    required this.commentCount,
    required this.publishedAt,
    this.url,
  });

  /// Largest Unix time (in seconds) that [DateTime] can represent.
  static const _maxEpochSeconds = 8640000000000;

  /// Builds a [Story] from the raw API payload, or returns `null` when the
  /// item is not a displayable story (deleted, dead, missing fields...).
  static Story? tryFromJson(Map<String, Object?> json) {
    final id = json['id'];
    final title = json['title'];
    final time = json['time'];
    final isHidden = json['deleted'] == true || json['dead'] == true;

    if (isHidden ||
        id is! int ||
        title is! String ||
        title.isEmpty ||
        time is! int ||
        time < 0 ||
        time > _maxEpochSeconds) {
      return null;
    }

    final author = json['by'];
    final score = json['score'];
    final comments = json['descendants'];
    final rawUrl = json['url'];
    final url = rawUrl is String ? Uri.tryParse(rawUrl) : null;

    return Story(
      id: id,
      title: title,
      author: author is String ? author : '',
      score: score is int ? score : 0,
      commentCount: comments is int ? comments : 0,
      publishedAt: DateTime.fromMillisecondsSinceEpoch(
        time * 1000,
        isUtc: true,
      ),
      url: (url != null && url.hasScheme && url.host.isNotEmpty) ? url : null,
    );
  }

  final int id;
  final String title;
  final String author;
  final int score;
  final int commentCount;
  final DateTime publishedAt;

  /// External link; `null` for text posts such as "Ask HN".
  final Uri? url;

  /// The Hacker News comments page for this story.
  Uri get discussionUrl =>
      Uri.https('news.ycombinator.com', '/item', {'id': '$id'});

  /// Short domain shown next to the title, e.g. `github.com`.
  String? get domain {
    final host = url?.host;
    if (host == null) return null;
    return host.startsWith('www.') ? host.substring(4) : host;
  }

  @override
  List<Object?> get props => [
    id,
    title,
    author,
    score,
    commentCount,
    publishedAt,
    url,
  ];
}
