/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';
import 'package:uuid/uuid.dart';

import 'custom_theme_config.dart';

part 'custom_theme_pack.freezed.dart';
part 'custom_theme_pack.g.dart';

@freezed
sealed class CustomThemePack with _$CustomThemePack {
  @HiveType(typeId: 19)
  const factory CustomThemePack({
    @HiveField(0) required String uuid,
    @HiveField(1) required String name,
    @HiveField(2) required CustomThemeConfig lightConfig,
    // null = use lightConfig for both light and dark
    @HiveField(3) CustomThemeConfig? darkConfig,
    // Absolute path in app documents directory; SVG or PNG
    @HiveField(4) String? logoPath,
    // null = use logoPath for dark too
    @HiveField(5) String? logoDarkPath,
  }) = _CustomThemePack;

  const CustomThemePack._();

  factory CustomThemePack.fromJson(Map<String, dynamic> json) => _$CustomThemePackFromJson(json);

  factory CustomThemePack.create({
    required String name,
    required CustomThemeConfig lightConfig,
    CustomThemeConfig? darkConfig,
    String? logoPath,
    String? logoDarkPath,
  }) {
    return CustomThemePack(
      uuid: const Uuid().v4(),
      name: name,
      lightConfig: lightConfig,
      darkConfig: darkConfig,
      logoPath: logoPath,
      logoDarkPath: logoDarkPath,
    );
  }
}
