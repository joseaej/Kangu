import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences prefs;

  SharedPreferencesService._(this.prefs);
  

  static Future<SharedPreferencesService> getInstance() async {
    final prefs = await SharedPreferences.getInstance();
    return SharedPreferencesService._(prefs);
  }

  void setCompletedWelcomeOnBoarding()async{
    await prefs.setBool("completedWelcomeOnBoarding", true);
  }

  bool readCompletedWelcomeOnBoarding(){
    bool? welcomeOnBoarding = prefs.getBool("completedWelcomeOnBoarding");
    return welcomeOnBoarding??false;
  }
}