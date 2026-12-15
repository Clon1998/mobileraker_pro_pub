/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import '../public_stub.dart';
import 'data/model/gcode_structure.dart';
import 'data/model/layer_render_data.dart';

class GCodeLayerRenderer {
  const GCodeLayerRenderer(this.source);

  final GCodeStructure source;

  LayerRenderData createRenderDataForFilePosition(int filePos) =>
      throw const ProFeatureUnavailableException('The G-code preview');

  LayerRenderData createRenderDataForLayer({
    required int layerIndex,
    int? stopAtMove,
    int? stopAtFilePos,
    bool lastNext = true,
  }) => throw const ProFeatureUnavailableException('The G-code preview');
}
