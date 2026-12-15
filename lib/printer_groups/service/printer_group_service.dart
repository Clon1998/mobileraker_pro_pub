/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../public_stub.dart';
import '../data/model/printer_group.dart';

part 'printer_group_service.g.dart';

/// Always empty in the public build.
@riverpod
Stream<List<PrinterGroup>> printerGroups(Ref ref) => Stream.value(const []);

class PrinterGroupService {
  const PrinterGroupService();

  Future<void> save(PrinterGroup group) async => throw const ProFeatureUnavailableException('Printer groups');

  Future<void> delete(PrinterGroup group) async => throw const ProFeatureUnavailableException('Printer groups');

  void initialize() {}
}

@Riverpod(keepAlive: true)
PrinterGroupService printerGroupService(Ref ref) => const PrinterGroupService();
