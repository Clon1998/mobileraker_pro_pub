/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/enums/webcam_service_type.dart';
import 'package:common/ui/components/webcam_status_view.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../public_stub.dart';

typedef ImageBuilder = Widget Function(BuildContext context, Widget image);

/// The public build has no WebRTC client, use an MJPEG webcam instead.
class WebRtc extends StatelessWidget {
  const WebRtc({
    super.key,
    required this.camUri,
    required this.dio,
    required this.service,
    this.headers = const {},
    this.rotation = 0,
    this.transform,
    this.stackContent = const [],
    this.imageBuilder,
    this.statusStyle = WebcamStatusStyle.compact,
  });

  final Uri camUri;
  final Map<String, String> headers;
  final int rotation;
  final Matrix4? transform;
  final List<Widget> stackContent;
  final ImageBuilder? imageBuilder;
  final Dio dio;
  final WebcamServiceType service;
  final WebcamStatusStyle statusStyle;

  @override
  Widget build(BuildContext context) => const Center(child: ProFeaturePlaceholder(feature: 'WebRTC'));
}
