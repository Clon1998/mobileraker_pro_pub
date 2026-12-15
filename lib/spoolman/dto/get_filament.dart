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
import 'spoolman_tag.dart';

part 'get_filament.freezed.dart';
part 'get_filament.g.dart';

@freezed
sealed class GetFilament with _$GetFilament, SpoolmanIdentifiableDtoMixin {
  const GetFilament._();

  @StringIntegerConverter()
  @StringDoubleConverter()
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory GetFilament({
    required int id,
    required DateTime registered,
    String? name,
    GetVendor? vendor,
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
    @Default(20) int colorSimilarityThreshold,
    String? externalId,
    String? multiColorDirection,
    @JsonKey(readValue: multiColorHexesReadValue, toJson: multiColorHexesToJson) List<String>? multiColorHexes,
    Map<String, String>? extra,

    /// Linked NFC tags, null on servers before v0.27.0.
    List<SpoolmanTag>? tags,
  }) = _GetFilament;

  factory GetFilament.fromJson(Map<String, dynamic> json) => _$GetFilamentFromJson(json);
}
