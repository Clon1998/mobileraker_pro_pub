/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/ui/theme/theme_pack.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/model/custom_theme_config.dart';
import '../data/model/custom_theme_pack.dart';
import '../repository/custom_theme_repository_impl.dart';

part 'custom_theme_service.g.dart';

@riverpod
Stream<List<CustomThemePack>> customThemePacks(Ref ref) => ref.watch(customThemeRepositoryProvider).watchAll();

@riverpod
List<ThemePack> customThemePacksAsThemePack(Ref ref) => const [];

/// Only a rough preview from the primary color, the real theme generation is not part of the public build.
ThemePack buildThemePack(CustomThemePack pack) {
  ThemeData theme(CustomThemeConfig config, Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Color(config.primaryColor), brightness: brightness),
  );

  return ThemePack(
    name: pack.name,
    lightTheme: theme(pack.lightConfig, Brightness.light),
    darkTheme: pack.darkConfig != null ? theme(pack.darkConfig!, Brightness.dark) : null,
  );
}

class CustomThemeService {
  const CustomThemeService(this._ref);

  final Ref _ref;

  Future<void> save(CustomThemePack pack) => _ref.read(customThemeRepositoryProvider).save(pack);

  Future<void> delete(CustomThemePack pack) => _ref.read(customThemeRepositoryProvider).delete(pack.uuid);
}

@Riverpod(keepAlive: true)
CustomThemeService customThemeService(Ref ref) => CustomThemeService(ref);
