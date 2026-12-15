/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/enums/sort_kind_enum.dart';
import 'package:common/data/enums/sort_mode_enum.dart';
import 'package:common/data/model/sort_configuration.dart';

/// The Spoolman lists that can be sorted, each with its sort modes and default order.
enum SpoolmanSortTarget {
  spools(SortConfiguration(SortMode.spoolId, SortKind.ascending)),
  spoolGroups(SortConfiguration(SortMode.name, SortKind.ascending)),
  filaments(SortConfiguration(SortMode.spoolId, SortKind.ascending)),
  vendors(SortConfiguration(SortMode.spoolId, SortKind.ascending));

  const SpoolmanSortTarget(this.defaultSort);

  final SortConfiguration defaultSort;

  List<SortMode> get modes => switch (this) {
    spools => SortMode.availableForSpools(),
    spoolGroups => SortMode.availableForSpoolGroups(),
    filaments => SortMode.availableForSpoolmanFilaments(),
    vendors => SortMode.availableForSpoolmanVendors(),
  };

  /// Spoolman's `sort` query value, none in the public build.
  String? query(SortConfiguration sort) => null;
}
