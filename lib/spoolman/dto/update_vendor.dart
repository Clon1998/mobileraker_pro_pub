/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';

import 'spoolman_dto_mixin.dart';

part 'update_vendor.freezed.dart';
part 'update_vendor.g.dart';

@freezed
sealed class UpdateVendor with _$UpdateVendor, SpoolmanUpdateDtoMixin {
  const UpdateVendor._();

  @JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
  const factory UpdateVendor({
    @JsonKey(includeToJson: false) required int id,
    String? name,
    String? comment,
    @JsonKey(name: 'empty_spool_weight') double? spoolWeight,
    String? externalId,
    Map<String, String>? extra,
    /// JSON keys sent as null, which clears these fields in Spoolman.
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(<String>{}) Set<String> cleared,
  }) = _UpdateVendor;

  factory UpdateVendor.fromJson(Map<String, dynamic> json) => _$UpdateVendorFromJson(json);
}
