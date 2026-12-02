import 'package:shared/shared.dart';

/// Raw API payload for a story, with every field valid by default.
Map<String, Object?> storyJson(
  int id, {
  Map<String, Object?> overrides = const {},
}) => {
  'id': id,
  'type': 'story',
  'title': 'Story $id',
  'by': 'author$id',
  'score': id * 10,
  'descendants': id,
  'time': 1700000000,
  'url': 'https://www.example.com/$id',
  ...overrides,
};

Story story(int id) => Story.tryFromJson(storyJson(id))!;
