// ignore_for_file: use_build_context_synchronously

import 'package:flover_hub/core/components/state/connectivity_state.dart';
import 'package:flover_hub/core/components/utils/constants.dart';
import 'package:flover_hub/core/components/widgets/custom_snackbar.dart';
import 'package:flover_hub/core/features/auth/view/user_register.dart';

import 'package:flover_hub/core/features/home_screen.dart';

import '../services/auth_service.dart';
import '../../../components/utils/helper_functions.dart';
import '../../../components/utils/package_export.dart';

class RegisterScreens extends ConsumerStatefulWidget {
  const RegisterScreens({super.key});

  @override
  ConsumerState<RegisterScreens> createState() => RegisterScreensController();
}

class RegisterScreensController extends ConsumerState<RegisterScreens> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController emailController;
  late TextEditingController passwordController;

  bool saveButtonPressed = false;

  bool isLoading = false;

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
        final res = await AuthService().signUp(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        var resData = res.data;
        final User? user = resData?.user;

        if (user != null) {
          setState(() {
            isLoading = false;
          });
          showCustomSnackbar(
            context,
            title: "Register Success",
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
            title: "Register Error",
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
    return RegisterScreensView(this);
  }
}
