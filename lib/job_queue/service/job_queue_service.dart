/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'dart:async';

import 'package:common/data/dto/job_queue/job_queue_status.dart';
import 'package:common/service/selected_machine_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../public_stub.dart';

part 'job_queue_service.g.dart';

@riverpod
JobQueueService jobQueueService(Ref ref, String machineUUID) => const JobQueueService();

/// Always an empty queue in the public build.
@riverpod
Stream<JobQueueStatus> jobQueue(Ref ref, String machineUUID) =>
    Stream.value(JobQueueStatus(queueState: QueueState.ready));

@riverpod
JobQueueService jobQueueServiceSelected(Ref ref) =>
    ref.watch(jobQueueServiceProvider(ref.watch(selectedMachineProvider).requireValue!.uuid));

@riverpod
FutureOr<JobQueueStatus> jobQueueSelected(Ref ref) => JobQueueStatus(queueState: QueueState.ready);

class JobQueueService {
  const JobQueueService();

  static Never _unavailable() => throw const ProFeatureUnavailableException('The job queue');

  Future<JobQueueStatus> queueStatus() async => JobQueueStatus(queueState: QueueState.ready);

  Future<JobQueueStatus> enqueueJobs(List<String> files, [bool reset = false]) async => _unavailable();

  Future<JobQueueStatus> enqueueJob(String file, [bool reset = false]) async => _unavailable();

  Future<JobQueueStatus> dequeueJobs(List<String> jobIds) async => _unavailable();

  Future<JobQueueStatus> dequeueJob(String jobId) async => _unavailable();

  Future<JobQueueStatus> pauseQueue() async => _unavailable();

  Future<JobQueueStatus> startQueue() async => _unavailable();
}
