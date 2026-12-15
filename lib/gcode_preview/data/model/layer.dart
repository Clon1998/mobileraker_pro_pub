/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'layer.freezed.dart';

@freezed
sealed class Layer with _$Layer {
  const factory Layer({
    required double z, //The z position of the layer
    required int move, // The first index of a move in the layer (Relative to the moves list)
    required int filePos, // The file position at which the layer starts
  }) = _Layer;
}
