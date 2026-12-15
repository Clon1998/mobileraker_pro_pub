/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../public_stub.dart';
import 'ad_block_unit.dart';

part 'admobs.g.dart';

@riverpod
Future<bool> isConsentFormAvailable(Ref ref) async => false;

@riverpod
Future<bool> canRequestAds(Ref ref) async => false;

/// The public build has no ads.
@riverpod
bool adFree(Ref ref) => true;

@Riverpod(retry: noRetry)
Future<Ad> bannerAd(Ref ref, AdSize adSize, AdBlockUnit unit, [BannerAdListener? listener]) async =>
    throw const ProFeatureUnavailableException('Ads');
