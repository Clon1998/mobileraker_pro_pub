/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../misc/json_util.dart';
import 'get_filament.dart';
import 'spoolman_dto_mixin.dart';

part 'update_spool.freezed.dart';
part 'update_spool.g.dart';

@freezed
sealed class UpdateSpool with _$UpdateSpool, SpoolmanUpdateDtoMixin {
  const UpdateSpool._();

  @JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
  const factory UpdateSpool({
    @JsonKey(includeToJson: false) required int id,
    DateTime? firstUsed,
    DateTime? lastUsed,
    @JsonKey(name: 'filament_id', toJson: spoolmanEntityToJson) GetFilament? filament,
    double? remainingWeight,
    double? usedWeight,
    double? remainingLength,
    double? usedLength,
    double? initialWeight,
    double? spoolWeight,
    double? price,
    String? location,
    String? lotNr,
    String? comment,
    bool? archived,
    Map<String, String>? extra,
    /// JSON keys sent as null, which clears these fields in Spoolman.
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(<String>{}) Set<String> cleared,
  }) = _UpdateSpool;

  factory UpdateSpool.fromJson(Map<String, dynamic> json) => _$UpdateSpoolFromJson(json);
}
