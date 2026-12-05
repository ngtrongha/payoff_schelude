import 'package:freezed_annotation/freezed_annotation.dart';

import '../constants/default_seed_constants.dart';
import 'json_converters.dart';

part 'card_installment.freezed.dart';
part 'card_installment.g.dart';

/// Credit card installment obligation (e.g. TPBank EVO 56M / 12 months).
@freezed
abstract class CardInstallment with _$CardInstallment {
  const CardInstallment._();

  const factory CardInstallment({
    required String id,
    required String userId,
    required String cardName,
    @SafeDoubleConverter() required double totalAmount,
    required int termMonths,
    @SafeDoubleConverter() @Default(6.99) double conversionFee,
    @DateOnlyConverter() required DateTime startDate,
  }) = _CardInstallment;

  factory CardInstallment.fromJson(Map<String, dynamic> json) =>
      _$CardInstallmentFromJson(json);

  double get monthlyPayment => termMonths <= 0 ? 0.0 : totalAmount / termMonths;

  double get oneTimeConversionFeeAmount => totalAmount * (conversionFee / 100.0);

  factory CardInstallment.defaultTpBankEvo({
    required DateTime startDate,
    String id = 'default-card-evo',
    String userId = 'local-user',
  }) => CardInstallment(
    id: id,
    userId: userId,
    cardName: DefaultSeedConstants.cardName,
    totalAmount: DefaultSeedConstants.cardTotalAmount,
    termMonths: DefaultSeedConstants.cardTermMonths,
    conversionFee: DefaultSeedConstants.cardDefaultConversionFeePercent,
    startDate: DateTime(startDate.year, startDate.month),
  );
}
