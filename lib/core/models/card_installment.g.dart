// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_installment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardInstallment _$CardInstallmentFromJson(Map<String, dynamic> json) =>
    _CardInstallment(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      cardName: json['card_name'] as String,
      totalAmount: const SafeDoubleConverter().fromJson(json['total_amount']),
      termMonths: (json['term_months'] as num).toInt(),
      conversionFee: json['conversion_fee'] == null
          ? 6.99
          : const SafeDoubleConverter().fromJson(json['conversion_fee']),
      startDate: const DateOnlyConverter().fromJson(
        json['start_date'] as String,
      ),
    );

Map<String, dynamic> _$CardInstallmentToJson(
  _CardInstallment instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'card_name': instance.cardName,
  'total_amount': const SafeDoubleConverter().toJson(instance.totalAmount),
  'term_months': instance.termMonths,
  'conversion_fee': const SafeDoubleConverter().toJson(instance.conversionFee),
  'start_date': const DateOnlyConverter().toJson(instance.startDate),
};
