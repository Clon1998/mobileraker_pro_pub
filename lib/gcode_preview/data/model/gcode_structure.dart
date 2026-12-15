/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';

import 'layer.dart';

part 'gcode_structure.freezed.dart';

/// A parsed G-code file, without its moves as the public build has no parser.
@freezed
sealed class GCodeStructure with _$GCodeStructure {
  const GCodeStructure._();

  const factory GCodeStructure({required List<Layer> layers}) = _GCodeStructure;

  int get maxLayer => layers.length;
}
