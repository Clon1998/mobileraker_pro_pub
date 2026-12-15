/*
 * Copyright (c) 2025-2026. Patrick Schmidt.
 * All rights reserved.
 */

// string (ExtraFieldType)
// Enum: "text" "integer" "integer_range" "float" "float_range" "datetime" "boolean" "choice"
// Type of the field

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum SpoolmanExtraType {
  text,
  integer,
  integerRange,
  float,
  floatRange,
  datetime,
  boolean,
  choice,
}
