import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'details_booking_di.dart';
import 'map_di.dart';
import 'onboarding_di.dart';
import 'places_di.dart';
import 'route_di.dart';
import 'user_di.dart';

/// Service Locator (GetIt). الاستخدام بأي مكان:  sl<PlacesRepository>()
/// ⚠️ ما تستخدموه داخل الـ Widgets مباشرة. الـ Widgets بتاخد الـ Cubit من
/// BlocProvider/context.read، والـ Cubit بياخد الـ Repository بالـ constructor.
final GetIt sl = GetIt.instance;

Future<void> setupDependencies() async {
  // ---- خارجية (مشتركة بين الكل) ----
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);
  sl.registerLazySingleton<http.Client>(() => http.Client());

  // ---- كل عضو بيسجّل فيتشرو بملفو ----
  registerPlacesDependencies(); //         العضو 4
  registerDetailsBookingDependencies(); // العضو 1
  registerMapDependencies(); //            العضو 2
  registerRouteDependencies(); //          العضو 3
  registerUserDependencies(); //           العضو 5
  registerOnboardingDependencies(); //     العضو 1 (سبلاش + تعريف)
}
