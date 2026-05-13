abstract class TelemetryService {
  void log(String message);

  void trackEvent(String name, {Map<String, dynamic>? params});

  void trackMetric(String name, num value);

  void trackError(Object error, StackTrace? stackTrace);
}
