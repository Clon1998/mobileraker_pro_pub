/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'dart:async';

import 'package:common/data/dto/jrpc/rpc_response.dart';
import 'package:common/data/dto/pagination_result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../public_stub.dart';
import '../dto/create_filament.dart';
import '../dto/create_spool.dart';
import '../dto/create_vendor.dart';
import '../dto/get_extra_field.dart';
import '../dto/get_filament.dart';
import '../dto/get_spool.dart';
import '../dto/get_vendor.dart';
import '../dto/spool_group.dart';
import '../dto/spoolman_entity_type_enum.dart';
import '../dto/spoolman_filter.dart';
import '../dto/update_filament.dart';
import '../dto/update_spool.dart';
import '../dto/update_vendor.dart';
import '../spoolman_server_info.dart';

part 'spoolman_service.g.dart';

@riverpod
SpoolmanService spoolmanService(Ref ref, String machineUUID) => const SpoolmanService();

@riverpod
class ActiveSpool extends _$ActiveSpool {
  @override
  Stream<GetSpool?> build(String machineUUID) => Stream.value(null);
}

@Riverpod(retry: noRetry)
Future<SpoolmanServerInfo> spoolmanServerInfo(Ref ref, String machineUUID) =>
    ref.watch(spoolmanServiceProvider(machineUUID)).getServerInfo();

@riverpod
class SpoolmanCurrency extends _$SpoolmanCurrency {
  @override
  String build(String machineUUID) => 'USD';
}

@riverpod
Future<PaginationResult<GetSpool>> spoolList(
  Ref ref,
  String machineUUID, {
  int? page,
  int? pageSize,
  SpoolmanFilter? filters,
}) =>
    ref.watch(spoolmanServiceProvider(machineUUID)).spoolList(pageSize: pageSize, page: page, filter: filters?.filters);

@riverpod
Future<PaginationResult<SpoolGroup>> spoolGroupList(
  Ref ref,
  String machineUUID,
  SpoolGroupBy groupBy, {
  int? page,
  int? pageSize,
  SpoolmanFilter? filters,
}) => ref
    .watch(spoolmanServiceProvider(machineUUID))
    .spoolGroups(groupBy, pageSize: pageSize, page: page, filter: filters?.filters);

@riverpod
Future<PaginationResult<GetFilament>> filamentList(
  Ref ref,
  String machineUUID, {
  int? page,
  int? pageSize,
  SpoolmanFilter? filters,
}) => ref
    .watch(spoolmanServiceProvider(machineUUID))
    .filamentList(pageSize: pageSize, page: page, filter: filters?.filters);

@riverpod
Future<PaginationResult<GetVendor>> vendorList(
  Ref ref,
  String machineUUID, {
  int? page,
  int? pageSize,
  SpoolmanFilter? filters,
}) => ref
    .watch(spoolmanServiceProvider(machineUUID))
    .vendorList(pageSize: pageSize, page: page, filter: filters?.filters);

@riverpod
Future<GetSpool?> spool(Ref ref, String machineUUID, int spoolID) =>
    ref.watch(spoolmanServiceProvider(machineUUID)).spool(spoolID);

@riverpod
Future<GetFilament?> filament(Ref ref, String machineUUID, int filamentID) =>
    ref.watch(spoolmanServiceProvider(machineUUID)).filament(filamentID);

@riverpod
Future<GetVendor?> vendor(Ref ref, String machineUUID, int vendorID) =>
    ref.watch(spoolmanServiceProvider(machineUUID)).vendor(vendorID);

@riverpod
Future<List<GetExtraField>> spoolmanExtraFields(Ref ref, String machineUUID, SpoolmanEntityType type) =>
    ref.watch(spoolmanServiceProvider(machineUUID)).getExtraFieldsFor(type);

/// Spoolman without any data in the public build, changes throw a [ProFeatureUnavailableException].
class SpoolmanService {
  const SpoolmanService();

  static Never _unavailable() => throw const ProFeatureUnavailableException('Spoolman');

  static PaginationResult<T> _empty<T>(int? page, int? pageSize) =>
      PaginationResult(const [], 0, page ?? 0, pageSize ?? 1);

  Stream<GetSpool?> get activeSpoolStream => const Stream.empty();

  Future<PaginationResult<GetSpool>> spoolList({int? pageSize, int? page, Map<String, dynamic>? filter}) async =>
      _empty(page, pageSize);

  Future<PaginationResult<SpoolGroup>> spoolGroups(
    SpoolGroupBy groupBy, {
    int? pageSize,
    int? page,
    Map<String, dynamic>? filter,
  }) async => _empty(page, pageSize);

  Future<PaginationResult<GetFilament>> filamentList({int? pageSize, int? page, Map<String, dynamic>? filter}) async =>
      _empty(page, pageSize);

  Future<PaginationResult<GetVendor>> vendorList({int? pageSize, int? page, Map<String, dynamic>? filter}) async =>
      _empty(page, pageSize);

  Future<GetSpool?> spool(int id) async => null;

  Future<GetFilament?> filament(int id) async => null;

  Future<GetVendor?> vendor(int id) async => null;

  Future<GetSpool?> getActiveSpool() async => null;

  Future<RpcResponse> setActiveSpool(GetSpool spool) async => _unavailable();

  Future<RpcResponse> clearActiveSpool() async => _unavailable();

  Future<GetSpool> archiveSpool(GetSpool spool, [bool archive = true]) async => _unavailable();

  Future<GetSpool> adjustFilamentOnSpool({required GetSpool spool, double? length, double? weight}) async =>
      _unavailable();

  Future<GetSpool> measureSpool({required GetSpool spool, required double grossWeight}) async => _unavailable();

  Future<SpoolmanServerInfo> getServerInfo() async => _unavailable();

  Future<String> getSystemCurrency() async => 'USD';

  Future<List<GetExtraField>> getExtraFieldsFor(SpoolmanEntityType type) async => const [];

  Future<GetSpool> createSpool(CreateSpool spool) async => _unavailable();

  Future<GetFilament> createFilament(CreateFilament filament) async => _unavailable();

  Future<GetVendor> createVendor(CreateVendor vendor) async => _unavailable();

  Future<GetSpool> updateSpool(UpdateSpool spool) async => _unavailable();

  Future<GetFilament> updateFilament(UpdateFilament filament) async => _unavailable();

  Future<GetVendor> updateVendor(UpdateVendor vendor) async => _unavailable();

  Future<GetSpool> deleteSpool(GetSpool spool) async => _unavailable();

  Future<GetFilament> deleteFilament(GetFilament filament) async => _unavailable();

  Future<GetVendor> deleteVendor(GetVendor vendor) async => _unavailable();

  Future<List<String>> allMaterials() async => [];

  Future<List<String>> allLocations() async => [];
}
