/*
 * Copyright (c) 2025-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';

part 'spoolman_filter.freezed.dart';
part 'spoolman_filter.g.dart';

/// This class is a wrapper that ensures we can safely use this for reiverpod.
/// The reason for that is, that this class will have the "same" identy/provide a good equals check
/// compared to using a Map directly.
@freezed
sealed class SpoolmanFilter with _$SpoolmanFilter {
  const SpoolmanFilter._();

  factory SpoolmanFilter.empty() {
    return SpoolmanFilter({});
  }

  const factory SpoolmanFilter(
    Map<String, dynamic> filters,
  ) = _SpoolmanFilter;

  factory SpoolmanFilter.fromJson(Map<String, dynamic> json) => _$SpoolmanFilterFromJson(json);
}
