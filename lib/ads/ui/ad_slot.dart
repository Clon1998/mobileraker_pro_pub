/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../ad_placement.dart';

/// An ad space, always empty in the public build.
class AdSlot extends StatelessWidget {
  const AdSlot({super.key, required this.placement, this.slot = 0, this.padding = EdgeInsets.zero});

  final AdPlacement placement;

  final int slot;

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
