/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/converters/string_double_converter.dart';
import 'package:common/data/converters/string_integer_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mobileraker_pro/spoolman/dto/spoolman_dto_mixin.dart';

import '../../misc/json_util.dart';
import 'get_vendor.dart';

part 'create_filament.freezed.dart';
part 'create_filament.g.dart';

@freezed
sealed class CreateFilament with _$CreateFilament, SpoolmanDtoMixin {
  const CreateFilament._();

  @StringIntegerConverter()
  @StringDoubleConverter()
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory CreateFilament({
    String? name,
    @JsonKey(name: 'vendor_id', toJson: spoolmanEntityToJson) GetVendor? vendor,
    String? material,
    double? price,
    required double density,
    required double diameter,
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
  }) = _CreateFilament;

  factory CreateFilament.fromJson(Map<String, dynamic> json) => _$CreateFilamentFromJson(json);
}
