/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/converters/string_double_converter.dart';
import 'package:common/data/converters/string_integer_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../misc/json_util.dart';
import 'get_vendor.dart';
import 'spoolman_dto_mixin.dart';

part 'update_filament.freezed.dart';
part 'update_filament.g.dart';

@freezed
sealed class UpdateFilament with _$UpdateFilament, SpoolmanUpdateDtoMixin {
  const UpdateFilament._();

  @StringIntegerConverter()
  @StringDoubleConverter()
  @JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
  const factory UpdateFilament({
    @JsonKey(includeToJson: false) required int id,
    String? name,
    @JsonKey(name: 'vendor_id', toJson: spoolmanEntityToJson) GetVendor? vendor,
    String? material,
    double? price,
    double? density,
    double? diameter,
    double? weight,
    double? spoolWeight,
    String? articleNumber,
    String? comment,
    int? settingsExtruderTemp,
    int? settingsBedTemp,
    @JsonKey(fromJson: swapColorHexAlphaFromBack, toJson: swapColorHexAlphaFromFront) String? colorHex,
    @JsonKey(readValue: multiColorHexesReadValue, toJson: multiColorHexesToJson) List<String>? multiColorHexes,
    String? multiColorDirection,
    String? externalId,
    Map<String, String>? extra,
    /// JSON keys sent as null, which clears these fields in Spoolman.
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(<String>{}) Set<String> cleared,
  }) = _UpdateFilament;

  factory UpdateFilament.fromJson(Map<String, dynamic> json) => _$UpdateFilamentFromJson(json);
}
