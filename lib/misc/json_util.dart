/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import '../spoolman/dto/spoolman_dto_mixin.dart';

int? spoolmanEntityToJson(SpoolmanIdentifiableDtoMixin? entity) {
  return entity?.id;
}

/// Swaps the alpha channel from the back to the front
///
/// E.g. 1234ABFF -> FF1234AB
String? swapColorHexAlphaFromBack(String? colorHex) {
  if (colorHex == null) {
    return null;
  }
  return _swapColorHexAlphaChannel(colorHex, true);
}

/// Swaps the alpha channel from the front to the back
///
/// E.g. FF1234AB -> 1234ABFF
String? swapColorHexAlphaFromFront(String? colorHex) {
  if (colorHex == null) {
    return null;
  }
  return _swapColorHexAlphaChannel(colorHex, false);
}

/// Swaps the alpha channel with the color channel in a color hex string.
///
/// If the alpha channel is at the back, it will be moved to the front and vice versa.
///
String _swapColorHexAlphaChannel(String colorHex, [bool alphaAtBack = false]) {
  if (colorHex.length != 8) {
    return colorHex;
  }

  if (alphaAtBack) {
    return '${colorHex.substring(6)}${colorHex.substring(0, 6)}';
  } else {
    return '${colorHex.substring(2)}${colorHex.substring(0, 2)}';
  }
}

/// Reads a list of color hexes from a string.
List<String>? multiColorHexesReadValue(Map input, String key) {
  final json = input.cast<String, dynamic>();
  final rawString = json[key] as String?;
  return rawString?.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
}

/// Converts a list of color hexes to a string.
String? multiColorHexesToJson(List<String>? list) {
  return list?.join(',');
}
