/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

typedef LayerRenderMetaData = ({
  int layer,
  int maxLayer,
  int moveStart,
  int moveEnd,
  int currentMove,
  int filePosStart,
  int filePosEnd,
});

/// The parts of a rendered layer the app reads, the paths are not part of the public build.
class LayerRenderData {
  const LayerRenderData({required this.metaData});

  final LayerRenderMetaData metaData;
}
