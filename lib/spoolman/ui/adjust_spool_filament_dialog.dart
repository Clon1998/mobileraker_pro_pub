/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/service/ui/dialog_service_interface.dart';
import 'package:common/ui/dialog/mobileraker_dialog.dart';
import 'package:flutter/material.dart';

import '../../public_stub.dart';
import '../dto/get_spool.dart';

class AdjustSpoolFilamentArgs {
  const AdjustSpoolFilamentArgs({required this.machineUUID, required this.spool});

  final String machineUUID;
  final GetSpool spool;
}

class AdjustSpoolFilamentDialog extends StatelessWidget {
  const AdjustSpoolFilamentDialog({super.key, required this.request, required this.completer});

  /// The unit of a measured gross weight in the dialog's response.
  static const measuredUnit = 'measured';

  final DialogRequest request;
  final DialogCompleter completer;

  @override
  Widget build(BuildContext context) => MobilerakerDialog(
    dismissText: MaterialLocalizations.of(context).closeButtonLabel,
    onDismiss: () => completer(DialogResponse.aborted()),
    child: const ProFeaturePlaceholder(feature: 'Spoolman'),
  );
}
