abstract final class AuthValidators {
  static final _userNameRegex = RegExp(r'^[a-zA-Z0-9._-]+$');
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _vnPhoneRegex = RegExp(r'^(0|\+84)[0-9]{9,10}$');

  static String? validateUsername(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Tên đăng nhập không được để trống';
    if (trimmed.length < 3 || trimmed.length > 100) {
      return 'Tên đăng nhập từ 3 đến 100 ký tự';
    }
    if (!_userNameRegex.hasMatch(trimmed)) {
      return 'Tên đăng nhập chỉ gồm chữ, số, dấu . _ -';
    }
    return null;
  }

  static String? validateEmail(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Email không được để trống';
    if (!_emailRegex.hasMatch(trimmed)) return 'Email không hợp lệ';
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) return 'Mật khẩu không được để trống';
    if (value.length < 6 || value.length > 100) {
      return 'Mật khẩu phải từ 6 đến 100 ký tự';
    }
    return null;
  }

  static String? validateFirstName(String value) {
    if (value.trim().isEmpty) return 'Họ và tên đệm không được để trống';
    return null;
  }

  static String? validatePhoneOptional(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (!_vnPhoneRegex.hasMatch(trimmed)) {
      return 'Số điện thoại không hợp lệ (VD: 0912345678)';
    }
    return null;
  }
}
