/*
 * Copyright (c) 2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'ad_placement.dart';

part 'ad_source.g.dart';

/// Who fills an ad space.
enum AdSource { none, admob, coddy }

/// The public build has no ads.
@riverpod
AdSource adSource(Ref ref, AdPlacement placement) => AdSource.none;
