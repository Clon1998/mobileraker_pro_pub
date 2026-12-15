/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../public_stub.dart';
import '../dto/spoolman_dto_mixin.dart';
import '../dto/spoolman_filter.dart';

enum SpoolmanListType { spools, filaments, vendors }

class SpoolmanScrollPagination extends StatelessWidget {
  const SpoolmanScrollPagination({
    super.key,
    required this.machineUUID,
    required this.type,
    this.scrollController,
    EdgeInsets? padding,
    this.onEntryTap,
    this.filters,
    this.selected,
    this.header,
  }) : padding = padding ?? EdgeInsets.zero;

  /// A sliver shown above the list, e.g. a floating header.
  final Widget? header;
  final SpoolmanListType type;
  final String machineUUID;
  final ScrollController? scrollController;
  final EdgeInsets padding;
  final SpoolmanFilter? filters;
  final Function(SpoolmanIdentifiableDtoMixin)? onEntryTap;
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
