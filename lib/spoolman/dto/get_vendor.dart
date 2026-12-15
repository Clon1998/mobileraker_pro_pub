/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/converters/string_double_converter.dart';
import 'package:common/data/converters/string_integer_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'spoolman_dto_mixin.dart';

part 'get_vendor.freezed.dart';
part 'get_vendor.g.dart';

@freezed
sealed class GetVendor with _$GetVendor, SpoolmanIdentifiableDtoMixin {

  const GetVendor._();

  @StringIntegerConverter()
  @StringDoubleConverter()
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory GetVendor({
    required int id,
    required DateTime registered,
    required String name,
    String? comment,
    @JsonKey(name: 'empty_spool_weight') double? spoolWeight,
    String? externalId,
    Map<String, String>? extra,
  }) = _GetVendor;

  factory GetVendor.fromJson(Map<String, dynamic> json) => _$GetVendorFromJson(json);
}
