import 'package:flover_hub/core/components/routes/route.dart';
import 'package:flover_hub/core/components/utils/package_export.dart';
import '../../features/auth/controller/login_controller.dart';
import '../../features/home_screen.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case RootRoutes.login:
      return MaterialPageRoute(builder: (context) => LoginScreens());

    case RootRoutes.tab:
      return MaterialPageRoute(builder: (context) => const HomeScreenPage());

    default:
      {
        return _errorRoute();
      }
  }
}

Route<dynamic> _errorRoute() {
  return MaterialPageRoute(
    builder: (context) {
      return Scaffold(
        appBar: AppBar(title: const Text('ERROR'), centerTitle: true),
        body: const Center(child: Text('Page not found!')),
      );
    },
  );
}

Future<String> initialRoute() async {
  final user = Supabase.instance.client.auth.currentUser;
  return user == null ? RootRoutes.login : RootRoutes.tab;
}
