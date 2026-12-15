/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../../public_stub.dart';

class AboutCoddyAdSheet extends StatelessWidget {
  const AboutCoddyAdSheet({super.key});

  @override
  Widget build(BuildContext context) =>
      const Material(child: SafeArea(top: false, child: ProFeaturePlaceholder(feature: 'This ad')));
}
