/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../dto/spoolman_dto_mixin.dart';

/// Empty in the public build, which can't read NFC tags.
class SpoolmanTagsCard extends StatelessWidget {
  const SpoolmanTagsCard({super.key, required this.machineUUID, required this.entity});

  final String machineUUID;
  final SpoolmanIdentifiableDtoMixin entity;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
