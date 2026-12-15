/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/converters/string_double_converter.dart';
import 'package:common/data/converters/string_integer_converter.dart';
import 'package:common/util/extensions/object_extension.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'get_filament.dart';
import 'spoolman_dto_mixin.dart';
import 'spoolman_tag.dart';

part 'get_spool.freezed.dart';
part 'get_spool.g.dart';

@freezed
sealed class GetSpool with _$GetSpool, SpoolmanIdentifiableDtoMixin {
  const GetSpool._();

  @StringIntegerConverter()
  @StringDoubleConverter()
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory GetSpool({
    required int id,
    required DateTime registered,
    DateTime? firstUsed,
    DateTime? lastUsed,
    required GetFilament filament,
    double? remainingWeight,
    required double usedWeight,
    double? remainingLength,
    required double usedLength,
    double? initialWeight,
    double? spoolWeight,
    double? price,
    String? location,
    String? lotNr,
    String? comment,
    required bool archived,
    Map<String, String>? extra,

    /// Linked NFC tags, null on servers before v0.27.0.
    List<SpoolmanTag>? tags,
  }) = _GetSpool;

  factory GetSpool.fromJson(Map<String, dynamic> json) => _$GetSpoolFromJson(json);

  /// The share of the filament that is left (0..1), null if the weight of the full spool is unknown. Like Spoolman's
  /// remaining weight it is based on the spool's own initial weight, otherwise on the weight of the filament.
  double? get progress => (initialWeight ?? filament.weight)?.let((it) => it > 0 ? 1 - usedWeight / it : null);
}
