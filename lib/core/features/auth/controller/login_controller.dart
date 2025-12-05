// ignore_for_file: use_build_context_synchronously

import 'package:flover_hub/core/components/state/connectivity_state.dart';
import 'package:flover_hub/core/components/utils/constants.dart';
import 'package:flover_hub/core/components/widgets/custom_snackbar.dart';

import 'package:flover_hub/core/features/home_screen.dart';

import '../services/auth_service.dart';
import '../../../components/utils/helper_functions.dart';
import '../../../components/utils/package_export.dart';

import '../view/logins.dart';

class LoginScreens extends ConsumerStatefulWidget {
  const LoginScreens({super.key});

  @override
  ConsumerState<LoginScreens> createState() => LoginScreensController();
}

class LoginScreensController extends ConsumerState<LoginScreens> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool obscureText = true;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  String? email = "";
  String? password = "";
  bool saveButtonPressed = false;
  int currentIndex = 0;
  bool switchvalue = false;
  bool isLoading = false;
  String isCompleted = "";
  // late Login login;
  final DraggableScrollableController sheetController =
      DraggableScrollableController();
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  bool isChecked = false;
  Future<void> urlString(String? url) async {
    final link = Uri.parse(url!);
    if (await canLaunchUrl(link)) {
      await launchUrl(link);
    } else {
      throw 'Could not launch $url';
    }
  }

  void onChanged(bool? value) {
    setState(() {
      isChecked = value!;
    });
  }

  String isPasswordChanged = "";
  String isEmailChanged = "";

  void passwordOnChanged(String value) {
    setState(() {
      isPasswordChanged = value;
    });
    printData("identifier", isPasswordChanged);
  }

  void emailChanged(String value) {
    setState(() {
      isEmailChanged = value;
    });
    printData("identifier", isEmailChanged);
  }

  Future<void> loginUser() async {
    var connectivityStatusProvider = ref.read(connectivityStatusProviders);
    setState(() {
      saveButtonPressed = true;
    });
    printData("identifier", emailController.text.trim());
    FocusScope.of(context).unfocus();
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      setState(() {
        isLoading = true;
      });
      if (connectivityStatusProvider.value == ConnectivityStatus.isConnected) {
        final res = await AuthService().userLogin(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        var resData = res.data;
        final User? user = resData?.user;
        final Session? session = resData?.session;

        if (user != null && session != null) {
          setState(() {
            isLoading = false;
          });
          showCustomSnackbar(
            context,
            title: "Login Success",
            content: "User logged in successfully",
            type: SnackbarType.success,
            isTopPosition: false,
          );
          navigateAndReplaceRoute(context, const HomeScreenPage());
        } else {
          setState(() {
            isLoading = false;
          });

          showCustomSnackbar(
            context,
            title: "Login Error",
            content: res.message!,
            type: SnackbarType.error,
            isTopPosition: false,
          );
        }
      } else {
        setState(() {
          isLoading = false;
        });
        showCustomSnackbar(
          context,
          title: "Network Connection",
          content: "No Internet Connection",
          type: SnackbarType.error,
          isTopPosition: false,
        );
      }
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoginScreensView(this);
  }
}
