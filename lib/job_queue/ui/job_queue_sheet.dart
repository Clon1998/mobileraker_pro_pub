/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../public_stub.dart';

class JobQueueBottomSheet extends StatelessWidget {
  const JobQueueBottomSheet({super.key});

  @override
  Widget build(BuildContext context) =>
      const Material(child: SafeArea(top: false, child: ProFeaturePlaceholder(feature: 'The job queue')));
}
