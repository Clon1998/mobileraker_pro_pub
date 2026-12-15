/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:freezed_annotation/freezed_annotation.dart';

part 'spoolman_tag.freezed.dart';
part 'spoolman_tag.g.dart';

/// An NFC/RFID tag linked to a spool or a filament (Spoolman v0.27.0+). A tag belongs to one spool or filament.
@freezed
sealed class SpoolmanTag with _$SpoolmanTag {
  const SpoolmanTag._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory SpoolmanTag({
    /// The chip's UID as uppercase hex without separators, e.g. `04A2B3C4D5E6F7`.
    required String uid,

    /// What kind of tag it is (free text, e.g. `ntag`, `bambu`, `openprinttag`).
    String? format,
    required DateTime added,
  }) = _SpoolmanTag;

  factory SpoolmanTag.fromJson(Map<String, dynamic> json) => _$SpoolmanTagFromJson(json);

  /// The [uid] as colon separated bytes, the way tag readers show it (`04:A2:B3:…`).
  String get displayUid => formatUid(uid);

  /// Spoolman's spelling of a UID: uppercase hex, separators (`:`, `-`, `_`, spaces) stripped.
  static String normalizeUid(String uid) => uid.replaceAll(RegExp(r'[\s:_-]'), '').toUpperCase();

  /// [uid] as colon separated bytes.
  static String formatUid(String uid) {
    final normalized = normalizeUid(uid);
    if (normalized.length.isOdd || normalized.contains(RegExp('[^0-9A-F]'))) return normalized;
    return [for (var i = 0; i < normalized.length; i += 2) normalized.substring(i, i + 2)].join(':');
  }
}
