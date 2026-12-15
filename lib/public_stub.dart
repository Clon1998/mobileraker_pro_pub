/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/exceptions/mobileraker_exception.dart';
import 'package:flutter/material.dart';

/// Thrown by everything in this package that only works with the closed source `mobileraker_pro`.
class ProFeatureUnavailableException extends MobilerakerException {
  const ProFeatureUnavailableException(String feature) : super('$feature is not available in the public build');
}

/// For `@Riverpod(retry: noRetry)`: the stubs fail on purpose, trying again does not help.
Duration? noRetry(int retryCount, Object error) => null;

/// Shown in place of the widgets that are only part of the closed source `mobileraker_pro`.
class ProFeaturePlaceholder extends StatelessWidget {
  const ProFeaturePlaceholder({super.key, required this.feature});

  final String feature;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.extension_off_outlined, color: themeData.colorScheme.onSurfaceVariant),
          const SizedBox(height: 8),
          Text(
            '$feature is not available in the public build',
            textAlign: TextAlign.center,
            style: themeData.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
