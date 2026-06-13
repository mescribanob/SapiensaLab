import 'package:get_it/get_it.dart';
import '../network/api_client.dart';

/// Punto único de configuración de dependencias.
final GetIt sl = GetIt.instance;

const String kApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:3000/api/v1',
);

Future<void> initDependencies() async {
  final api = await ApiClient.create(baseUrl: kApiBaseUrl);
  sl.registerSingleton<ApiClient>(api);
}
