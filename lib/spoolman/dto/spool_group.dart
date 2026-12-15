/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';

import 'get_filament.dart';
import 'get_vendor.dart';

part 'spool_group.freezed.dart';
part 'spool_group.g.dart';

/// The axes spools can be grouped by (`GET /v1/spool/group`, Spoolman v0.26.0+).
enum SpoolGroupBy {
  filament,
  location,
  vendor,
  material;

  /// The `group_by` query value.
  String get queryValue => name;

  /// The spool list filter matching exactly the spools of the group [key] (null: the field is unset). Values are
  /// quoted, Spoolman matches quoted strings exactly instead of as substring; an empty value matches unset fields.
  Map<String, dynamic> spoolFilterFor(String? key) => switch (this) {
    SpoolGroupBy.filament => {'filament.id': key},
    // -1: spools of filaments without a vendor
    SpoolGroupBy.vendor => {'filament.vendor.id': key ?? '-1'},
    SpoolGroupBy.material => {'filament.material': key == null ? '' : '"$key"'},
    SpoolGroupBy.location => {'location': key == null ? '' : '"$key"'},
  };
}

/// One group of spools with the aggregates Spoolman computed over the spools matching the filters.
///
/// Spoolman v0.26.0+. The spools of a group are not part of it (`preview` only exists since v0.27.1), load them with
/// [SpoolGroupBy.spoolFilterFor].
@freezed
sealed class SpoolGroup with _$SpoolGroup {
  const SpoolGroup._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory SpoolGroup({
    required String groupBy,

    /// The filament/vendor ID as string, the value for material and location. Null if the field is unset (spools
    /// without location, filaments without vendor or material).
    String? key,
    required int spoolCount,
    required int inUseCount,
    double? totalRemainingWeight,
    DateTime? lastUsed,

    /// Only for `group_by=filament`.
    GetFilament? filament,

    /// Only for `group_by=vendor`.
    GetVendor? vendor,
  }) = _SpoolGroup;

  factory SpoolGroup.fromJson(Map<String, dynamic> json) => _$SpoolGroupFromJson(json);
}
