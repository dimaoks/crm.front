import 'package:freezed_annotation/freezed_annotation.dart';

part 'ols_mock.freezed.dart';

@freezed
abstract class OlsMock with _$OlsMock {
  const factory OlsMock({
    required int id,
    required String name,
    required bool create,
    required bool read,
    required bool update,
    required bool delete,
    required bool modifyAll,
    required bool viewAll,
  }) = _OlsMock;
}
