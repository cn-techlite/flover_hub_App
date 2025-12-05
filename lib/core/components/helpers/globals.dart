import '../utils/constants.dart';
import '../utils/package_export.dart';

final GetIt getIt = GetIt.instance;

class AppGlobals {
  factory AppGlobals() => instance;

  AppGlobals._();

  static final AppGlobals instance = AppGlobals._();

  String? isLoggedIn;
  int? isViewed;
  String? userEmail = "";
  String? userPassword = "";
  String? token = "";
  int? userId = 0;
  String? userName = "";
  String? userPhone = "";

  Future<void> init() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    userId = await getIntFromLocalStorage(name: "userId") ?? 0;
    token = await getFromLocalStorage(name: "token") ?? "";
    userEmail = await getFromLocalStorage(name: "userEmail") ?? "";
    userPassword = await getFromLocalStorage(name: "userPassword") ?? "";
    userName = await getFromLocalStorage(name: "userName") ?? "";
    userPhone = await getFromLocalStorage(name: "userPhone") ?? "";

    isViewed = preferences.getInt('onBoard');
    isLoggedIn = preferences.getString('isLoggedIn') ?? "";

    isViewed = preferences.getInt('onBoard');
    isLoggedIn = preferences.getString('isLoggedIn') ?? "";
    printData("userId", userId);
    printData("UserEmail", userEmail);
    printData("Token", token);
  }

  void dispose() {}
}

AppGlobals globals = getIt.get<AppGlobals>();
Future<void> setupLocator() async {
  // Register dependencies
}
