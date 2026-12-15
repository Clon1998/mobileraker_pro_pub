/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import '../data/model/custom_theme_pack.dart';

abstract class CustomThemeRepository {
  Stream<List<CustomThemePack>> watchAll();

  Future<List<CustomThemePack>> findAll();

  Future<void> save(CustomThemePack pack);

  Future<void> delete(String uuid);
}
