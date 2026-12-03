import 'package:feature_profile/src/domain/entities/customer_preferences.dart';

abstract final class ProfileValidators {
  static final _vnPhoneRegex = RegExp(
    r'^(0|\+84)(3[2-9]|5[6|8|9]|7[0|6-9]|8[1-9]|9[0-9])[0-9]{7}$',
  );
  static final _nameRegex = RegExp(r"^[\p{L}\s'\-]+$", unicode: true);
  static final _httpsUrlRegex = RegExp(r'^https?://.+');

  static String? validateFirstName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Họ và tên đệm không được để trống';
    if (trimmed.length > 50) return 'Họ và tên đệm tối đa 50 ký tự';
    if (!_nameRegex.hasMatch(trimmed)) {
      return 'Họ và tên đệm chỉ chứa chữ cái và khoảng trắng';
    }
    return null;
  }

  static String? validateLastNameOptional(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > 50) return 'Tên tối đa 50 ký tự';
    if (!_nameRegex.hasMatch(trimmed)) {
      return 'Tên chỉ chứa chữ cái và khoảng trắng';
    }
    return null;
  }

  static String? validatePhoneOptional(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (!_vnPhoneRegex.hasMatch(trimmed)) {
      return 'Số điện thoại Việt Nam không hợp lệ (VD: 0912345678)';
    }
    return null;
  }

  static String? validateAvatarUrlOptional(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > 1000) return 'URL ảnh đại diện tối đa 1000 ký tự';
    if (!_httpsUrlRegex.hasMatch(trimmed)) {
      return 'URL phải bắt đầu bằng http:// hoặc https://';
    }
    return null;
  }

  static String? validatePassword(String value, {String label = 'Mật khẩu'}) {
    if (value.isEmpty) return '$label không được để trống';
    if (value.length < 6 || value.length > 100) {
      return '$label phải từ 6 đến 100 ký tự';
    }
    return null;
  }

  static String? validateConfirmPassword(
    String newPassword,
    String confirmPassword,
  ) {
    if (confirmPassword.isEmpty) return 'Vui lòng xác nhận mật khẩu mới';
    if (newPassword != confirmPassword) return 'Mật khẩu xác nhận không khớp';
    return null;
  }

  static String? validatePreferences({
    required List<String> districts,
    required ResourceCategoryPreference resourceCategory,
    double? budgetMin,
    double? budgetMax,
  }) {
    if (districts.length > 5) return 'Chọn tối đa 5 quận/khu vực';
    if (districts.isEmpty &&
        resourceCategory == ResourceCategoryPreference.any) {
      return 'Chọn ít nhất 1 khu vực hoặc 1 loại không gian cụ thể';
    }
    if (budgetMin != null && budgetMin < 0) {
      return 'Ngân sách tối thiểu không được âm';
    }
    if (budgetMax != null && budgetMax < 0) {
      return 'Ngân sách tối đa không được âm';
    }
    if (budgetMin != null && budgetMax != null && budgetMin > budgetMax) {
      return 'Ngân sách tối thiểu không được lớn hơn ngân sách tối đa';
    }
    return null;
  }
}
