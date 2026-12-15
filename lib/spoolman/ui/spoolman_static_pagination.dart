/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../public_stub.dart';
import '../dto/spoolman_dto_mixin.dart';
import '../dto/spoolman_filter.dart';
import 'spoolman_scroll_pagination.dart';

class SpoolmanStaticPagination extends StatelessWidget {
  const SpoolmanStaticPagination({
    super.key,
    required this.machineUUID,
    required this.type,
    this.onEntryTap,
    this.initialCount = 5,
    this.filters,
    this.exclude,
  });

  final SpoolmanFilter? filters;
  final int initialCount;
  final SpoolmanListType type;
  final String machineUUID;
  final Function(SpoolmanIdentifiableDtoMixin)? onEntryTap;
  final SpoolmanIdentifiableDtoMixin? exclude;

  @override
  Widget build(BuildContext context) => const ProFeaturePlaceholder(feature: 'Spoolman');
}
