import 'package:freezed_annotation/freezed_annotation.dart';

part 'volume_data_point.freezed.dart';
part 'volume_data_point.g.dart';

@freezed
class VolumeDataPoint with _$VolumeDataPoint {
  const factory VolumeDataPoint({
    required DateTime date,
    required double totalVolumeKg,
  }) = _VolumeDataPoint;

  factory VolumeDataPoint.fromJson(Map<String, dynamic> json) =>
      _$VolumeDataPointFromJson(json);
}
