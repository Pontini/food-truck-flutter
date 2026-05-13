import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

import '../core/telemetry_service.dart';
import '../provider/error_provider.dart';
import '../provider/event_provider.dart';
import '../provider/log_provider.dart';
import '../provider/metric_provider.dart';
import '../provider/impl/default_error_provider.dart';
import '../provider/impl/default_event_provider.dart';
import '../provider/impl/default_log_provider.dart';
import '../provider/impl/default_metric_provider.dart';
import '../service/telemetry_food_truck_service_impl.dart';

class ObservabilityInitializer {
  static Future<void> setup(GetIt getIt) async {
    getIt.registerLazySingleton(() => Logger());

    getIt.registerLazySingleton<LogProvider>(() => DefaultLogProvider(getIt()));

    getIt.registerLazySingleton<EventProvider>(DefaultEventProvider.new);

    getIt.registerLazySingleton<MetricProvider>(DefaultMetricProvider.new);

    getIt.registerLazySingleton<ErrorProvider>(DefaultErrorProvider.new);

    getIt.registerLazySingleton<TelemetryService>(
      () => TelemetryFoodTruckServiceImpl(
        logProvider: getIt(),
        eventProvider: getIt(),
        metricProvider: getIt(),
        errorProvider: getIt(),
      ),
    );
  }
}
