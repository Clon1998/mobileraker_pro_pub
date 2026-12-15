/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mobileraker_pro/spoolman/dto/spoolman_dto_mixin.dart';

import '../../misc/json_util.dart';
import 'get_filament.dart';

part 'create_spool.freezed.dart';
part 'create_spool.g.dart';

@freezed
sealed class CreateSpool with _$CreateSpool, SpoolmanDtoMixin {
  const CreateSpool._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory CreateSpool({
    DateTime? firstUsed,
    DateTime? lastUsed,
    @JsonKey(name: 'filament_id', toJson: spoolmanEntityToJson) required GetFilament filament,
    double? price,
    double? initialWeight,
    double? spoolWeight,
    double? remainingWeight,
    double? usedWeight,
    String? location,
    String? lotNr,
    String? comment,
    Map<String, String>? extra,
  }) = _CreateSpool;

  factory CreateSpool.fromJson(Map<String, dynamic> json) => _$CreateSpoolFromJson(json);
}
