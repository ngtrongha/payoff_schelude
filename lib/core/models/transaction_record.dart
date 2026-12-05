import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_converters.dart';

part 'transaction_record.freezed.dart';
part 'transaction_record.g.dart';

enum TransactionType { income, expense }

/// Daily ride-hailing income or operating expense log.
@freezed
abstract class TransactionRecord with _$TransactionRecord {
  const factory TransactionRecord({
    required String id,
    required String userId,
    @DateOnlyConverter() required DateTime date,
    required TransactionType type,
    required String category,
    @SafeDoubleConverter() required double amount,
    @Default('') String note,
  }) = _TransactionRecord;

  factory TransactionRecord.fromJson(Map<String, dynamic> json) =>
      _$TransactionRecordFromJson(json);
}
