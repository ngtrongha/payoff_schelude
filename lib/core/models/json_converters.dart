import 'package:json_annotation/json_annotation.dart';

/// Converts between Supabase `date` strings (`YYYY-MM-DD`) and local [DateTime].
class DateOnlyConverter implements JsonConverter<DateTime, String> {
  const DateOnlyConverter();

  @override
  DateTime fromJson(String json) {
    final parsed = DateTime.parse(json);
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  @override
  String toJson(DateTime object) {
    final y = object.year.toString().padLeft(4, '0');
    final m = object.month.toString().padLeft(2, '0');
    final d = object.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}

/// Converts nullable Supabase `date` strings (`YYYY-MM-DD`) to/from [DateTime?].
class NullableDateOnlyConverter implements JsonConverter<DateTime?, String?> {
  const NullableDateOnlyConverter();

  @override
  DateTime? fromJson(String? json) {
    if (json == null || json.isEmpty) return null;
    final parsed = DateTime.parse(json);
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  @override
  String? toJson(DateTime? object) {
    if (object == null) return null;
    final y = object.year.toString().padLeft(4, '0');
    final m = object.month.toString().padLeft(2, '0');
    final d = object.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}

/// Safely converts Postgres `numeric` (returned as num or String) to [double].
class SafeDoubleConverter implements JsonConverter<double, Object?> {
  const SafeDoubleConverter();

  @override
  double fromJson(Object? json) {
    if (json == null) return 0.0;
    if (json is num) return json.toDouble();
    if (json is String) return double.tryParse(json) ?? 0.0;
    return 0.0;
  }

  @override
  Object? toJson(double object) => object;
}
