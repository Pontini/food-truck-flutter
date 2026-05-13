import 'package:observability/src/core/telemetry_flags.dart';
import 'package:observability/src/core/telemetry_service.dart';

import 'package:observability/src/provider/error_provider.dart';
import 'package:observability/src/provider/event_provider.dart';
import 'package:observability/src/provider/log_provider.dart';
import 'package:observability/src/provider/metric_provider.dart';

class TelemetryFoodTruckServiceImpl implements TelemetryService {
  final LogProvider logProvider;

  final EventProvider eventProvider;

  final MetricProvider metricProvider;

  final ErrorProvider errorProvider;

  TelemetryFoodTruckServiceImpl({
    required this.logProvider,
    required this.eventProvider,
    required this.metricProvider,
    required this.errorProvider,
  });

  @override
  void log(String message) {
    if (!TelemetryFlags.enableLogs) return;

    logProvider.debug(message);
  }

  @override
  void trackEvent(String name, {Map<String, dynamic>? params}) {
    if (!TelemetryFlags.enableEvents) return;

    eventProvider.track(name, params: params);
  }

  @override
  void trackMetric(String name, num value) {
    if (!TelemetryFlags.enableMetrics) return;

    metricProvider.trackMetric(name, value);
  }

  @override
  void trackError(Object error, StackTrace? stackTrace) {
    if (!TelemetryFlags.enableErrors) return;

    errorProvider.trackError(error, stackTrace);
  }
}
