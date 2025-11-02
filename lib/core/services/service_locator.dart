import 'package:get_it/get_it.dart';
import 'package:kangu/core/services/shared_preferences_service.dart';
import 'package:kangu/data/repositories/auth_repository.dart';
import 'package:kangu/features/auth/login_view_model.dart';
import 'package:kangu/features/auth/register_view_model.dart';
import 'package:kangu/features/onboard/welcome_view_moder.dart';

final locator = GetIt.instance;

void setUpDependencies() async{
  final sharedPreferenceInstance = await  SharedPreferencesService.getInstance();
  locator.registerLazySingleton<AuthRepository>(() => AuthRepository());
  locator.registerSingleton<SharedPreferencesService>(sharedPreferenceInstance);

   
  // VIEW MODELS

  locator.registerFactory<LoginViewModel>(
    () => LoginViewModel(repository: locator<AuthRepository>()),
  );
  locator.registerFactory<RegisterViewModel>(
    () => RegisterViewModel(repository: locator<AuthRepository>()),
  );
  locator.registerFactory<WelcomeViewModel>(
  () => WelcomeViewModel(
    prefsService: locator<SharedPreferencesService>(),
  ),
);
}