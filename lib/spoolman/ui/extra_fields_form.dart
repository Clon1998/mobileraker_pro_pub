/*
 * Copyright (c) 2025-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../dto/spoolman_entity_type_enum.dart';

/// Empty in the public build.
class ExtraFieldsFormSection extends StatelessWidget {
  const ExtraFieldsFormSection({
    super.key,
    required this.machineUUID,
    required this.type,
    this.extraValues,
    required this.header,
  });

  final String machineUUID;
  final SpoolmanEntityType type;
  final Map<String, String>? extraValues;
  final Widget header;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

extension ExtraFieldsFormExtension on Map<String, dynamic> {
  /// The values of the extra fields in the form, none in the public build.
  Map<String, String> extractExtraFields({String prefix = 'extra_'}) => {};
}
