/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/dto/files/gcode_file.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../public_stub.dart';
import 'data/model/gcode_structure.dart';

part 'providers.g.dart';

/// Always fails in the public build, the preview page shows the error.
@Riverpod(retry: noRetry)
class GcodeStructure extends _$GcodeStructure {
  @override
  Future<GCodeStructure> build(String machineUUID, GCodeFile file) async =>
      throw const ProFeatureUnavailableException('The G-code preview');
}
