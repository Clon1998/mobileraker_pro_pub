/*
 * Copyright (c) 2025-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

/// The public build has no ads, so there is nothing to ask the user for.
class AdMobsConsent extends StatelessWidget {
  const AdMobsConsent({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
