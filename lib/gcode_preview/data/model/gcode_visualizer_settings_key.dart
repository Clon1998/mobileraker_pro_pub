/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/service/setting_service.dart';

enum GCodeVisualizerSettingsKey implements KeyValueStoreKey {
  showGrid('showGrid', true),
  showAxes('showAxes', true),
  showPreviousLayer('showPreviousLayer', false),
  // showCurrentLayer('showCurrentLayer', true),
  showNextLayer('showNextLayer', false),
  showExtrusion('showExtrusion', true),
  showTravel('showTravel', true),
  showRetraction('showRetraction', true),
  extrusionWidthMultiplier('extrusionWidthMultiplier', 1.0);

  @override
  final String key;

  @override
  final Object? defaultValue;

  const GCodeVisualizerSettingsKey(this.key, [this.defaultValue]);
}
