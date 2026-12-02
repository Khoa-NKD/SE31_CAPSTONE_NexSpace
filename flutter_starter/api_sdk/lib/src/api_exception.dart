/// Every failure raised by this SDK is an [ApiException], so callers can
/// handle network problems with a single `on ApiException` clause.
sealed class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// The request never got a response (offline, DNS failure, timeout...).
final class NetworkException extends ApiException {
  const NetworkException(super.message);
}

/// The server answered with a non-2xx status code.
base class HttpStatusException extends ApiException {
  const HttpStatusException(
    this.statusCode,
    super.message, {
    this.responseBody,
  });

  final int statusCode;

  /// Raw response body, e.g. to show validation errors from a 400/422.
  final String? responseBody;
}

/// 401: the token is missing, expired or revoked. Catch this to log out.
final class UnauthorizedException extends HttpStatusException {
  const UnauthorizedException(String message, {super.responseBody})
    : super(401, message);
}

/// The server answered, but the body was not the JSON shape we expected.
final class ResponseFormatException extends ApiException {
  const ResponseFormatException(super.message);
}
