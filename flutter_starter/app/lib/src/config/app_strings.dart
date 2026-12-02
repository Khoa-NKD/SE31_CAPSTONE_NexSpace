import 'package:shared/shared.dart';

/// Every user-facing string lives here, ready to be swapped for
/// `flutter_localizations` when the app needs more than one language.
abstract final class AppStrings {
  static const appTitle = 'Flutter Starter';
  static const homeTitle = 'Tin nổi bật';
  static const storyTitle = 'Chi tiết bài viết';
  static const retry = 'Thử lại';
  static const loadMore = 'Tải thêm';
  static const noStories = 'Chưa có bài viết nào.';
  static const unknownAuthor = 'ẩn danh';
  static const textPost = 'Bài viết dạng văn bản, không có link ngoài.';
  static const articleLink = 'Link bài viết';
  static const discussionLink = 'Thảo luận trên Hacker News';
  static const copyLink = 'Sao chép link';
  static const linkCopied = 'Đã sao chép link';
  static const pageNotFound = 'Không tìm thấy trang';

  static String points(int score) => '$score điểm';
  static String comments(int count) => '$count bình luận';

  static String forError(StoriesError error) => switch (error) {
    StoriesError.network =>
      'Không kết nối được mạng. Kiểm tra Internet rồi thử lại.',
    StoriesError.server => 'Máy chủ đang gặp sự cố. Vui lòng thử lại sau.',
    StoriesError.invalidData => 'Dữ liệu nhận về không hợp lệ.',
  };
}
