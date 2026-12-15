/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mobileraker_pro/spoolman/dto/spoolman_dto_mixin.dart';

part 'create_vendor.freezed.dart';
part 'create_vendor.g.dart';

@freezed
sealed class CreateVendor with _$CreateVendor, SpoolmanDtoMixin {
  const CreateVendor._();
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory CreateVendor({
    required String name,
    String? comment,
    @JsonKey(name: 'empty_spool_weight') double? spoolWeight,
    String? externalId,
    Map<String, String>? extra,
  }) = _CreateVendor;

  factory CreateVendor.fromJson(Map<String, dynamic> json) => _$CreateVendorFromJson(json);
}
