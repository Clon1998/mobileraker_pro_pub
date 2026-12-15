/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../public_stub.dart';
import '../data/model/custom_theme_pack.dart';
import 'custom_theme_repository.dart';

part 'custom_theme_repository_impl.g.dart';

@Riverpod(keepAlive: true)
CustomThemeRepository customThemeRepository(Ref ref) => const CustomThemeRepositoryImpl();

/// Always empty in the public build.
class CustomThemeRepositoryImpl implements CustomThemeRepository {
  const CustomThemeRepositoryImpl();

  @override
  Stream<List<CustomThemePack>> watchAll() => Stream.value(const []);

  @override
  Future<List<CustomThemePack>> findAll() async => const [];

  @override
  Future<void> save(CustomThemePack pack) async => throw const ProFeatureUnavailableException('Custom themes');

  @override
  Future<void> delete(String uuid) async => throw const ProFeatureUnavailableException('Custom themes');
}
