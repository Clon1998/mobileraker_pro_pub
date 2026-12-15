/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';
import 'package:uuid/uuid.dart';

part 'group_preset.freezed.dart';
part 'group_preset.g.dart';

/// A named temperature preset broadcastable to every member of a [PrinterGroup].
/// Mirrors the shape of the per-machine `TemperaturePreset`, but is Hive-native
/// since printer groups are stored locally rather than on the printer's Moonraker DB.
@freezed
sealed class GroupPreset with _$GroupPreset {
  @HiveType(typeId: 21)
  const factory GroupPreset({
    @HiveField(0) required String uuid,
    @HiveField(1) required String name,
    @HiveField(2) @Default(170) int extruderTemp,
    @HiveField(3) @Default(60) int bedTemp,
    @HiveField(4) String? customGCode,
  }) = _GroupPreset;

  const GroupPreset._();

  factory GroupPreset.fromJson(Map<String, dynamic> json) => _$GroupPresetFromJson(json);

  factory GroupPreset.create({
    required String name,
    int extruderTemp = 170,
    int bedTemp = 60,
    String? customGCode,
  }) {
    return GroupPreset(
      uuid: const Uuid().v4(),
      name: name,
      extruderTemp: extruderTemp,
      bedTemp: bedTemp,
      customGCode: customGCode,
    );
  }
}
