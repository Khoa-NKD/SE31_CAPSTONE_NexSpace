/// Mọi path của app ở một chỗ để module điều hướng sang nhau mà không import nhau.
abstract final class AppRoutes {
  static const home = '/';
  static const login = '/login';
  static const register = '/register';
  static const verifyEmail = '/verify-email';
  static String verifyEmailOf(String email) =>
      '/verify-email?email=${Uri.encodeQueryComponent(email)}';
  static const forgotPassword = '/forgot-password';
  static String forgotPasswordWithToken(String token) =>
      '/forgot-password?token=${Uri.encodeQueryComponent(token)}';

  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const changePassword = '/profile/change-password';
  static const preferences = '/profile/preferences';
  static const settings = '/settings';
  static const about = '/about';
  static const privacyPolicy = '/privacy-policy';
  static const termsOfService = '/terms-of-service';

  // Phase 2: Workspaces, Map, Favorites, Saved Searches
  static const workspaces = '/workspaces';
  static String workspacesWithQuery({
    String? search,
    String? category,
    String? city,
    String? district,
    bool nearby = false,
    double? lat,
    double? lng,
  }) {
    final params = <String, String>{};
    if (search != null && search.isNotEmpty) params['search'] = search;
    if (category != null && category.isNotEmpty) params['category'] = category;
    if (city != null && city.isNotEmpty) params['city'] = city;
    if (district != null && district.isNotEmpty) params['district'] = district;
    if (nearby) params['nearby'] = 'true';
    if (lat != null) params['lat'] = lat.toString();
    if (lng != null) params['lng'] = lng.toString();
    if (params.isEmpty) return workspaces;
    return Uri(path: workspaces, queryParameters: params).toString();
  }

  static const workspaceDetail = '/workspaces/:id';
  static String workspaceDetailOf(String id) => '/workspaces/$id';

  static const favorites = '/favorites';
  static const savedSearches = '/saved-searches';

  // Phase 3: Seats, Booking Review, Confirmation Pass, My Bookings, Refunds
  static const workspaceSeats = '/workspaces/:id/seats';
  static String workspaceSeatsOf(
    String workspaceId, {
    String? startTime,
    String? endTime,
    String? priceType,
  }) {
    final params = <String, String>{};
    if (startTime != null && startTime.isNotEmpty) {
      params['startTime'] = startTime;
    }
    if (endTime != null && endTime.isNotEmpty) {
      params['endTime'] = endTime;
    }
    if (priceType != null && priceType.isNotEmpty) {
      params['priceType'] = priceType;
    }
    final path = '/workspaces/$workspaceId/seats';
    return params.isEmpty
        ? path
        : Uri(path: path, queryParameters: params).toString();
  }

  static const bookingReview = '/booking/review';
  static String bookingReviewOf({
    int? workspaceId,
    int? resourceId,
    int? bookingId,
    String? bookingCode,
    String? startTime,
    String? endTime,
    String? priceType,
    int? partySize,
  }) {
    final params = <String, String>{};
    if (workspaceId != null) params['workspaceId'] = '$workspaceId';
    if (resourceId != null) params['resourceId'] = '$resourceId';
    if (bookingId != null) params['bookingId'] = '$bookingId';
    if (bookingCode != null && bookingCode.isNotEmpty) {
      params['bookingCode'] = bookingCode;
    }
    if (startTime != null && startTime.isNotEmpty) {
      params['startTime'] = startTime;
    }
    if (endTime != null && endTime.isNotEmpty) params['endTime'] = endTime;
    if (priceType != null && priceType.isNotEmpty) {
      params['priceType'] = priceType;
    }
    if (partySize != null) params['partySize'] = '$partySize';
    return Uri(path: bookingReview, queryParameters: params).toString();
  }

  static const bookingConfirmation = '/booking/confirmation';
  static String bookingConfirmationOf({int? bookingId, String? bookingCode}) {
    final params = <String, String>{};
    if (bookingId != null) params['bookingId'] = '$bookingId';
    if (bookingCode != null && bookingCode.isNotEmpty) {
      params['bookingCode'] = bookingCode;
    }
    return Uri(path: bookingConfirmation, queryParameters: params).toString();
  }

  static const myBookings = '/my-bookings';
  static const myRefunds = '/my-refunds';

  // Phase 4: PayOS VietQR Checkout, Payment History & E-Invoice Receipt
  static const paymentCheckout = '/payment/checkout';
  static String paymentCheckoutOf(
    int bookingId, {
    String? bookingCode,
    String? seatCode,
    String? serverTime,
    String? holdExpiresAt,
  }) {
    final params = <String, String>{'bookingId': '$bookingId'};
    if (bookingCode != null && bookingCode.isNotEmpty) {
      params['bookingCode'] = bookingCode;
    }
    if (seatCode != null && seatCode.isNotEmpty) {
      params['seatCode'] = seatCode;
    }
    if (serverTime != null && serverTime.isNotEmpty) {
      params['serverTime'] = serverTime;
    }
    if (holdExpiresAt != null && holdExpiresAt.isNotEmpty) {
      params['holdExpiresAt'] = holdExpiresAt;
    }
    return Uri(path: paymentCheckout, queryParameters: params).toString();
  }

  static const paymentHistory = '/payment/history';
  static const paymentReceipt = '/payment/receipt';
  static String paymentReceiptOf(int bookingId, {String? bookingCode}) {
    final params = <String, String>{'bookingId': '$bookingId'};
    if (bookingCode != null && bookingCode.isNotEmpty) {
      params['bookingCode'] = bookingCode;
    }
    return Uri(path: paymentReceipt, queryParameters: params).toString();
  }

  // Phase 5: Notifications, Booking Chat (STOMP), and NexBot AI Assistant
  static const notifications = '/notifications';
  static const chatInbox = '/chat';
  static const chatThread = '/chat/thread';
  static String chatThreadOf({int? conversationId, int? bookingId}) {
    final params = <String, String>{};
    if (conversationId != null) params['conversationId'] = '$conversationId';
    if (bookingId != null) params['bookingId'] = '$bookingId';
    return Uri(path: chatThread, queryParameters: params).toString();
  }

  static const nexBot = '/assistant';
  static String nexBotOf({int? workspaceId, String? currentPath}) {
    final params = <String, String>{};
    if (workspaceId != null) params['workspaceId'] = '$workspaceId';
    if (currentPath != null && currentPath.isNotEmpty) {
      params['currentPath'] = currentPath;
    }
    return params.isEmpty
        ? nexBot
        : Uri(path: nexBot, queryParameters: params).toString();
  }

  static const protectedPrefixes = [
    '/profile',
    '/settings',
    '/favorites',
    '/saved-searches',
    '/booking',
    '/my-bookings',
    '/my-refunds',
    '/payment',
    '/notifications',
    '/chat',
  ];

  static bool requiresAuth(String location) =>
      protectedPrefixes.any((prefix) => location.startsWith(prefix));
}
