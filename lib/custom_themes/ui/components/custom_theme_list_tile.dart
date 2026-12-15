/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:flutter/material.dart';

import '../../data/model/custom_theme_pack.dart';

class CustomThemeListTile extends StatelessWidget {
  const CustomThemeListTile({super.key, required this.pack, required this.onEdit, required this.onMore});

  final CustomThemePack pack;
  final VoidCallback onEdit;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(pack.name),
    onTap: onEdit,
    trailing: IconButton(icon: const Icon(Icons.more_vert), onPressed: onMore),
  );
}
