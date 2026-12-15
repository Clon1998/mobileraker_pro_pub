/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'custom_theme_config.freezed.dart';
part 'custom_theme_config.g.dart';

@freezed
sealed class CustomThemeConfig with _$CustomThemeConfig {
  @HiveType(typeId: 18)
  const factory CustomThemeConfig({
    @HiveField(0) required int primaryColor,
    @HiveField(1) int? secondaryColor,
    @HiveField(2) int? tertiaryColor,
    @HiveField(3) int? surfaceColor,
    @HiveField(4) @Default(true) bool useMaterial3,
    @HiveField(5) String? fontFamily,
    // Text/content color on surface (onSurface). null = auto-computed.
    @HiveField(6) int? onSurfaceColor,
    // App bar background color override (custom). null = use appBarStyleIndex.
    @HiveField(7) int? appBarColor,
    // M3 only: surface blend intensity (0–40). 0 = no tinting.
    @HiveField(8) @Default(0) int blendLevel,
    // M3 only: index into _kSurfaceModes list in custom_theme_service.dart.
    @HiveField(9) @Default(0) int surfaceModeIndex,
    // M3 only: index into _kAppBarStyles list in custom_theme_service.dart. Default 4 = scaffoldBackground.
    @HiveField(10) @Default(4) int appBarStyleIndex,
    // M3 only: how many user colors seed the full palette (1–7). 1 = primary only.
    @HiveField(11) @Default(1) int usedColors,
    // M3 light only: forces all light surfaces to pure white (no tinting).
    @HiveField(12) @Default(false) bool lightIsWhite,
    // M3 dark only: forces all dark surfaces to pure black (great for OLED).
    @HiveField(13) @Default(false) bool darkIsTrueBlack,
  }) = _CustomThemeConfig;

  const CustomThemeConfig._();

  factory CustomThemeConfig.fromJson(Map<String, dynamic> json) => _$CustomThemeConfigFromJson(json);
}
