/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../public_stub.dart';

class GCodePreviewCard extends StatelessWidget {
  const GCodePreviewCard({super.key, required this.machineUUID});

  static Widget preview() => const GCodePreviewCard(machineUUID: 'preview');

  final String machineUUID;

  @override
  Widget build(BuildContext context) => const Card(child: ProFeaturePlaceholder(feature: 'The G-code preview'));
}
