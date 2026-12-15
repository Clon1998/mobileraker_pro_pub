/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/dto/config/config_file.dart';
import 'package:flutter/material.dart';

import '../../public_stub.dart';
import '../data/model/layer_render_data.dart';

class GCodeLayerVisualizer extends StatelessWidget {
  const GCodeLayerVisualizer({super.key, required this.printerConfig, required this.currentLayer});

  final ConfigFile printerConfig;
  final LayerRenderData currentLayer;

  @override
  Widget build(BuildContext context) => const ProFeaturePlaceholder(feature: 'The G-code preview');
}
