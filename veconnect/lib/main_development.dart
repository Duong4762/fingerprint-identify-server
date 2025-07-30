import 'main_production.dart';

Future<void> main() async {
  await bootstrap(AppEnvironment.development);
}