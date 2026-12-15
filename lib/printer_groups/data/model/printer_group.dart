/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';
import 'package:uuid/uuid.dart';

import 'group_preset.dart';

part 'printer_group.freezed.dart';
part 'printer_group.g.dart';

@freezed
sealed class PrinterGroup with _$PrinterGroup {
  @HiveType(typeId: 20)
  const factory PrinterGroup({
    @HiveField(0) required String uuid,
    @HiveField(1) required String name,
    @HiveField(2) @Default([]) List<String> machineUUIDs,
    @HiveField(3) @Default([]) List<GroupPreset> presets,
  }) = _PrinterGroup;

  const PrinterGroup._();

  factory PrinterGroup.fromJson(Map<String, dynamic> json) => _$PrinterGroupFromJson(json);

  factory PrinterGroup.create({
    required String name,
    List<String> machineUUIDs = const [],
    List<GroupPreset> presets = const [],
  }) {
    return PrinterGroup(uuid: const Uuid().v4(), name: name, machineUUIDs: machineUUIDs, presets: presets);
  }

  bool get hasPresets => presets.isNotEmpty;
}
