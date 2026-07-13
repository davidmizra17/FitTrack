import 'package:freezed_annotation/freezed_annotation.dart';

part 'body_metric.freezed.dart';
part 'body_metric.g.dart';

@freezed
class BodyMetric with _$BodyMetric {
  const factory BodyMetric({
    required String date,
    double? weightKg,
    double? bodyFatPercent,
    double? muscleMassKg,
  }) = _BodyMetric;

  factory BodyMetric.fromJson(Map<String, dynamic> json) =>
      _$BodyMetricFromJson(json);
}
