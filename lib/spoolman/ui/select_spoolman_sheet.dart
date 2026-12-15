/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../public_stub.dart';

class SelectSpoolmanSheet extends StatelessWidget {
  const SelectSpoolmanSheet({super.key, required this.machineUUID});

  final String machineUUID;

  @override
  Widget build(BuildContext context) =>
      const Material(child: SafeArea(top: false, child: ProFeaturePlaceholder(feature: 'Spoolman')));
}
