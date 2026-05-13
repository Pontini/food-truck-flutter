import 'package:observability/observability.dart';
import 'package:logger/logger.dart';

class DefaultLogProvider implements LogProvider {
  final Logger _logger;

  DefaultLogProvider(this._logger);

  @override
  void debug(String message) {
    _logger.d(message);
  }

  @override
  void info(String message) {
    _logger.i(message);
  }

  @override
  void warning(String message) {
    _logger.w(message);
  }

  @override
  void error(String message, Object error) {
    _logger.e(message, error: error);
  }
}

class DefaultErrorProvider implements ErrorProvider {
  @override
  void trackError(Object error, StackTrace? stackTrace) {
    // TODO crashlytics/sentry integration
  }
}
