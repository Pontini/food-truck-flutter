import 'package:observability/src/provider/event_provider.dart';

class DefaultEventProvider implements EventProvider {
  @override
  void track(
      String eventName, {
        Map<String, dynamic>? params,
      }) {
    // TODO:
    // Integrar Firebase Analytics,
    // Datadog, Sentry, etc.

    print('EVENT: $eventName');
    print('PARAMS: $params');
  }
}