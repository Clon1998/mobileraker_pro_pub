/*
 * Copyright (c) 2025-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../dto/spoolman_entity_type_enum.dart';

/// Empty in the public build.
class ExtraFieldsView extends StatelessWidget {
  const ExtraFieldsView({super.key, required this.machineUUID, required this.type, this.extra});

  final String machineUUID;
  final SpoolmanEntityType type;
  final Map<String, String>? extra;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
