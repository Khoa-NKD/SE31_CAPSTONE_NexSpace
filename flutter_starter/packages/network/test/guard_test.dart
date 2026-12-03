import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

void main() {
  test('maps connection timeout to NetworkFailure', () async {
    final result = await guard<int>(() async {
      throw DioException.connectionTimeout(
        requestOptions: RequestOptions(path: '/test'),
        timeout: const Duration(seconds: 5),
      );
    });

    expect(
      result,
      isA<Err<int>>().having(
        (e) => e.failure,
        'failure',
        isA<NetworkFailure>(),
      ),
    );
  });

  test('maps 401 to UnauthorizedFailure', () async {
    final result = await guard<int>(() async {
      throw DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 401,
          data: {'message': 'Token hết hạn'},
        ),
        type: DioExceptionType.badResponse,
      );
    });

    expect(
      result,
      isA<Err<int>>().having(
        (e) => e.failure,
        'failure',
        isA<UnauthorizedFailure>().having(
          (f) => f.message,
          'message',
          'Token hết hạn',
        ),
      ),
    );
  });

  test('maps 409 to ConflictFailure', () async {
    final result = await guard<int>(() async {
      throw DioException(
        requestOptions: RequestOptions(path: '/bookings/hold'),
        response: Response(
          requestOptions: RequestOptions(path: '/bookings/hold'),
          statusCode: 409,
          data: {'message': 'Chỗ ngồi đã có người giữ'},
        ),
        type: DioExceptionType.badResponse,
      );
    });

    expect(
      result,
      isA<Err<int>>().having(
        (e) => e.failure,
        'failure',
        isA<ConflictFailure>().having(
          (f) => f.message,
          'message',
          'Chỗ ngồi đã có người giữ',
        ),
      ),
    );
  });

  test(
    'maps 400 validation errors to ServerFailure with fieldErrors',
    () async {
      final result = await guard<int>(() async {
        throw DioException(
          requestOptions: RequestOptions(path: '/auth/login'),
          response: Response(
            requestOptions: RequestOptions(path: '/auth/login'),
            statusCode: 400,
            data: {
              'message': 'Dữ liệu không hợp lệ',
              'errors': {'email': 'Email không đúng định dạng'},
            },
          ),
          type: DioExceptionType.badResponse,
        );
      });

      expect(
        result,
        isA<Err<int>>().having(
          (e) => e.failure,
          'failure',
          isA<ServerFailure>()
              .having((f) => f.statusCode, 'statusCode', 400)
              .having(
                (f) => f.fieldErrors['email'],
                'email error',
                'Email không đúng định dạng',
              ),
        ),
      );
    },
  );

  test('maps CheckedFromJsonException to ParseFailure', () async {
    final result = await guard<int>(() async {
      throw CheckedFromJsonException({}, 'id', 'int', 'invalid');
    });

    expect(
      result,
      isA<Err<int>>().having((e) => e.failure, 'failure', isA<ParseFailure>()),
    );
  });
}
