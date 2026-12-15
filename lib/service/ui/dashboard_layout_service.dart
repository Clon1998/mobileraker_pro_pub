/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/model/hive/dashboard_component.dart';
import 'package:common/data/model/hive/dashboard_component_type.dart';
import 'package:common/data/model/hive/dashboard_layout.dart';
import 'package:common/data/model/hive/dashboard_tab.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../public_stub.dart';

part 'dashboard_layout_service.g.dart';

/// The public build always uses the default layout.
@riverpod
Future<DashboardLayout> dashboardLayoutForMachine(Ref ref, String machineUUID) async =>
    ref.watch(dashboardLayoutServiceProvider).defaultDashboardLayout();

@Riverpod(keepAlive: true)
DashboardLayoutService dashboardLayoutService(Ref ref) => const DashboardLayoutService();

class DashboardLayoutService {
  const DashboardLayoutService();

  /// The default layout, without the cards that are not part of the public build.
  DashboardLayout defaultDashboardLayout() => DashboardLayout.create(
    name: 'Default',
    tabs: [
      _tab('General', 'nozzle', const [
        DashboardComponentType.machineStatus,
        DashboardComponentType.temperatureSensorPreset,
        DashboardComponentType.webcam,
        DashboardComponentType.controlXYZ,
        DashboardComponentType.zOffset,
      ]),
      _tab('Control', 'sliders', const [
        DashboardComponentType.macroGroup,
        DashboardComponentType.controlExtruder,
        DashboardComponentType.fans,
        DashboardComponentType.pins,
        DashboardComponentType.powerApi,
        DashboardComponentType.gcodeConsole,
        DashboardComponentType.groupedSliders,
        DashboardComponentType.bedMesh,
      ]),
    ],
  );

  DashboardLayout emptyDashboardLayout() =>
      DashboardLayout.create(name: 'Empty', tabs: [emptyDashboardTab('nozzle'), emptyDashboardTab('sliders')]);

  DashboardTab emptyDashboardTab([String icon = 'nozzle']) =>
      DashboardTab.create(name: 'Empty', icon: icon, components: []);

  DashboardLayout importFromJson(Map<String, dynamic> json) =>
      throw const ProFeatureUnavailableException('Importing dashboard layouts');

  Future<void> saveDashboardLayoutForMachine(String machineUUID, DashboardLayout layout) async =>
      throw const ProFeatureUnavailableException('Saving dashboard layouts');

  Future<List<DashboardLayout>> availableLayouts() async => const [];

  Future<void> persistLayout(DashboardLayout layout) async =>
      throw const ProFeatureUnavailableException('Saving dashboard layouts');

  Future<void> removeLayout(DashboardLayout layout) async =>
      throw const ProFeatureUnavailableException('Removing dashboard layouts');

  bool validateLayout(DashboardLayout layout, [bool throwIfError = false]) => true;

  static DashboardTab _tab(String name, String icon, List<DashboardComponentType> types) => DashboardTab.create(
    name: name,
    icon: icon,
    components: [for (final type in types) DashboardComponent.create(type: type)],
  );
}
