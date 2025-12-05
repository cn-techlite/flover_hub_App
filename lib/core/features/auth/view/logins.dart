import 'package:flover_hub/core/components/utils/helper_functions.dart';
import 'package:flover_hub/core/features/auth/controller/user_registration.dart';
import 'package:flutter/gestures.dart';
import 'package:flover_hub/core/components/utils/package_export.dart';
import 'package:flover_hub/core/components/utils/size_config.dart';
import '../../../components/architecture/mvc.dart';
import '../../../components/utils/app_buttons.dart';
import '../../../components/utils/colors.dart';
import '../../../components/widgets/app_text.dart';
import '../../../components/widgets/input.dart';

import '../controller/login_controller.dart';

class LoginScreensView
    extends StatelessView<LoginScreens, LoginScreensController> {
  const LoginScreensView(super.state, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          Container(
            height: 100.heightAdjusted,
            decoration: BoxDecoration(
              color: AppColors.black,
              image: DecorationImage(
                image: AssetImage("assets/images/login_image.png"),
                fit: BoxFit.fill,
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: DraggableScrollableSheet(
              controller: controller.sheetController,
              initialChildSize: 0.80,
              minChildSize: 0.8,
              maxChildSize: 1,
              builder: (_, scrollController) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.widthAdjusted),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 8),
                    ],
                  ),
                  child: ListView(
                    controller: scrollController,

                    children: [
                      Form(
                        key: controller.formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AppText(
                              isBody: false,
                              text: "Continue to Login in",
                              textAlign: TextAlign.center,
                              fontSize: 20,
                              color: AppColors.titleGrey,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w500,
                            ),
                            const AppText(
                              isBody: false,
                              text: "Let’s get you started.",
                              textAlign: TextAlign.center,
                              fontSize: 15,
                              color: AppColors.titleGrey,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w400,
                            ),
                            addVerticalSpacing(2),

                            GlobalTextField(
                              fieldName: 'Email Address',
                              keyBoardType: TextInputType.emailAddress,
                              textController: controller.emailController,
                              onChanged: (value) {
                                controller.emailChanged(value!);
                              },
                            ),
                            addVerticalSpacing(1),
                            GlobalTextField(
                              fieldName: 'Password',
                              obscureText: true,
                              isEyeVisible: true,
                              isNotePad: false,
                              keyBoardType: TextInputType.name,
                              textController: controller.passwordController,
                              onChanged: (String? value) {
                                controller.passwordOnChanged(value!);
                              },
                            ),
                            addVerticalSpacing(1),

                            controller.isEmailChanged.isEmpty ||
                                    controller.isPasswordChanged.isEmpty
                                ? AppButton(
                                    text: "Continue",
                                    onPressed: () {},
                                    widthPercent: 100,
                                    heightPercent: 8,
                                    btnColor: AppColors.buttonColor,
                                    isLoading: false,
                                  )
                                : AppButton(
                                    text: "Continue",
                                    onPressed: () {
                                      controller.loginUser();
                                    },
                                    widthPercent: 100,
                                    heightPercent: 8,
                                    isLoading: controller.isLoading,
                                  ),
                            addVerticalSpacing(1),
                            Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                onTap: () {
                                  // navigateToRoute(context, const ForgotPasswordScreen());
                                },
                                child: const AppText(
                                  isBody: true,
                                  text: "Forgot Password?",
                                  textAlign: TextAlign.end,
                                  fontSize: 18,
                                  color: AppColors.purple,
                                  fontStyle: FontStyle.normal,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),

                            addVerticalSpacing(2),
                            Center(
                              child: const AppText(
                                isBody: true,
                                text: "OR",
                                textAlign: TextAlign.center,
                                fontSize: 15,
                                color: AppColors.bodyGrey,
                                fontStyle: FontStyle.normal,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            addVerticalSpacing(2),
                            AppButton(
                              text: "",
                              onPressed: () {},
                              widthPercent: 100,
                              heightPercent: 8,
                              fontSize: 12,
                              borderRadius: 30,
                              borderColor: AppColors.white,
                              btnColor: AppColors.white,
                              isLoading: false,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  addHorizontalSpacing(4),
                                  Image.asset(
                                    "assets/images/google_icon.png",

                                    width: 8.widthAdjusted,
                                    height: 8.heightAdjusted,
                                  ),
                                  Expanded(
                                    child: AppText(
                                      isBody: true,
                                      text: "Continue with Google",
                                      textAlign: TextAlign.center,
                                      fontSize: 15,
                                      color: AppColors.black,
                                      fontStyle: FontStyle.normal,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            addVerticalSpacing(2),
                            AppButton(
                              text: "",
                              onPressed: () {},
                              widthPercent: 100,
                              heightPercent: 8,
                              fontSize: 12,
                              borderRadius: 30,
                              borderColor: AppColors.white,
                              btnColor: AppColors.white,
                              isLoading: false,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  addHorizontalSpacing(4),
                                  Image.asset(
                                    "assets/images/apple_icon.png",

                                    width: 8.widthAdjusted,
                                    height: 8.heightAdjusted,
                                  ),
                                  Expanded(
                                    child: AppText(
                                      isBody: true,
                                      text: "Continue with Apple",
                                      textAlign: TextAlign.center,
                                      fontSize: 15,
                                      color: AppColors.black,
                                      fontStyle: FontStyle.normal,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            addVerticalSpacing(2),
                            Center(
                              child: Text.rich(
                                textAlign: TextAlign.center,
                                TextSpan(
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Baloo",
                                    color: AppColors.bodyGrey,
                                    fontSize: 12.textSize,
                                  ),
                                  text: "Don't have an account? ",
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "Sign Up",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Baloo",
                                        color: AppColors.purple,
                                        fontSize: 15.textSize,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          navigateToRoute(
                                            context,
                                            const RegisterScreens(),
                                          );
                                        },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            addVerticalSpacing(.5),

                            Center(
                              child: Text.rich(
                                textAlign: TextAlign.center,
                                TextSpan(
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontFamily: "Baloo",
                                    color: AppColors.bodyGrey,
                                    fontSize: 12.textSize,
                                  ),
                                  text: "By continuing you agree to the ",
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "Rules and Policy",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontFamily: "Baloo",
                                        color: AppColors.bodyGrey,
                                        fontSize: 15.textSize,
                                        decoration: TextDecoration.underline,
                                        decorationColor: AppColors.white,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {},
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            addVerticalSpacing(2),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
