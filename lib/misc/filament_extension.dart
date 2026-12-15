/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/util/extensions/number_format_extension.dart';
import 'package:common/util/extensions/object_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mobileraker_pro/spoolman/dto/get_filament.dart';

extension UiFilament on GetFilament {
  Color? get color => colorHex?.let((it) => Color(int.tryParse(it, radix: 16) ?? Colors.white24.value));

  String displayNameWithDetails(NumberFormat numberFormat) {
    String out = '';
    if (name != null) {
      out += name!;
    }
    List<String> meta = [];
    if (material != null) {
      meta.add(material!);
    }
    meta.add(numberFormat.formatMillimeters(diameter));
    if (weight != null) {
      meta.add(numberFormat.formatGrams(weight!));
    }

    return '$out (${meta.join(', ')})';
  }
}
