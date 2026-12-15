/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../public_stub.dart';
import '../dto/get_filament.dart';
import '../dto/spool_group.dart';
import '../dto/spoolman_dto_mixin.dart';
import '../dto/spoolman_filter.dart';

class SpoolGroupList extends StatelessWidget {
  const SpoolGroupList({
    super.key,
    required this.machineUUID,
    required this.groupBy,
    this.filters,
    this.scrollController,
    this.onEntryTap,
    this.onAddSpool,
    this.selected,
    this.header,
  });

  final String machineUUID;
  final SpoolGroupBy groupBy;

  /// A sliver shown above the groups, e.g. a floating header.
  final Widget? header;
  final SpoolmanFilter? filters;
  final ScrollController? scrollController;
  final void Function(SpoolmanIdentifiableDtoMixin)? onEntryTap;
  final void Function(GetFilament)? onAddSpool;
  final SpoolmanIdentifiableDtoMixin? selected;

  @override
  Widget build(BuildContext context) => CustomScrollView(
    controller: scrollController,
    slivers: [
      ?header,
      const SliverToBoxAdapter(child: ProFeaturePlaceholder(feature: 'Spoolman')),
    ],
  );
}
