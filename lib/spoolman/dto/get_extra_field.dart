/*
 * Copyright (c) 2025-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mobileraker_pro/spoolman/dto/spoolman_dto_mixin.dart';
import 'package:mobileraker_pro/spoolman/dto/spoolman_entity_type_enum.dart';
import 'package:mobileraker_pro/spoolman/dto/spoolman_extra_type_enum.dart';

part 'get_extra_field.freezed.dart';
part 'get_extra_field.g.dart';

// E.g: {
// "name": "someText",
// "order": 2,
// "field_type": "text",
// "default_value": "\"Lala asda\"",
// "key": "test_text",
// "entity_type": "vendor"
// }
@freezed
sealed class GetExtraField with _$GetExtraField, SpoolmanDtoMixin {
  const GetExtraField._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory GetExtraField({
    required String key,
    required String name,
    required SpoolmanExtraType fieldType,
    required SpoolmanEntityType entityType,
    @Default(0) int order,
    String? defaultValue,
    String? unit,
    List<String>? choices,
    bool? multiChoice,
  }) = _GetExtraField;

  factory GetExtraField.fromJson(Map<String, dynamic> json) => _$GetExtraFieldFromJson(json);
}
