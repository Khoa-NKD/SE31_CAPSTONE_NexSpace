sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Không có kết nối mạng']);
}

final class ServerFailure extends Failure {
  const ServerFailure(
    super.message, {
    this.statusCode,
    this.fieldErrors = const {},
  });

  final int? statusCode;
  final Map<String, String> fieldErrors;
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Phiên đăng nhập đã hết hạn']);
}

final class ConflictFailure extends Failure {
  const ConflictFailure([
    super.message = 'Dữ liệu xung đột hoặc đã được cập nhật bởi phiên khác',
  ]);
}

final class ParseFailure extends Failure {
  const ParseFailure([super.message = 'Dữ liệu từ máy chủ không hợp lệ']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Đã có lỗi xảy ra, vui lòng thử lại']);
}
