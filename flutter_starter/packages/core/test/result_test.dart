import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Ok and Err preserve values and failures', () {
    const Result<int> ok = Ok(42);
    const Result<int> err = Err(ConflictFailure());

    expect(ok, isA<Ok<int>>().having((r) => r.value, 'value', 42));
    expect(
      err,
      isA<Err<int>>().having(
        (r) => r.failure,
        'failure',
        isA<ConflictFailure>(),
      ),
    );
  });
}
