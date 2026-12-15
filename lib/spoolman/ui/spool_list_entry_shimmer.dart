/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

class SpoolListEntryShimmer extends StatelessWidget {
  const SpoolListEntryShimmer({super.key, this.padding = const EdgeInsets.all(8.0)});

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(padding: padding, child: const LinearProgressIndicator());
}
