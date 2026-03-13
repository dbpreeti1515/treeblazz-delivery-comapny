import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tb_company/features/dynamic/auth/controller/signup_controller.dart';
import 'package:tb_company/features/dynamic/auth/view/widgets/passwordTextFeild.dart';
import 'package:tb_company/utils/comman/my_textfeild.dart';
import 'package:tb_company/utils/constant/app_colors.dart';

import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/utils.dart';
import '../../../../../utils/validators/validators.dart';
import '../../../../static/pages/screens/privacy_policy_screen.dart';
import '../../../../static/pages/screens/terms_and_conditions_screen.dart';
import '../widgets/custom_checkbox_widget.dart';
import '../widgets/login_with_socail_widget.dart';
import '../widgets/signinup_heading_widget.dart';

class SignUpScreen extends StatefulWidget {
  static const String routeName = '/signup';
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final signupController = Get.put(SignupController());

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.03,
          horizontal: width * 0.045,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.04),
              const SignInUpHeading(isSignIn: false),
              SizedBox(height: height * 0.03),
              // -- TextFormFields
              Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.disabled,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: signupController.nameController,
                      headingText: "Full Name",
                      hintText: "John deo",
                      prefixIcon: Iconsax.user_copy,
                      focusNode: signupController.nameNode,
                      validator: (value) => Validator.validateName(value),
                      keyboardType: TextInputType.name,
                      onChanged: (value) {
                        _formKey.currentState?.validate();
                      },
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context,
                            signupController.nameNode,
                            signupController.phoneNode);
                      },
                    ),
                    MyTextFeild(
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10)
                      ],
                      keyboardType: TextInputType.number,
                      controller: signupController.phoneController,
                      headingText: "Phone Number",
                      hintText: "79493**00",
                      prefixIcon: Iconsax.call_copy,
                      focusNode: signupController.phoneNode,
                      validator: Validator().validateContactNo,
                      onChanged: (value) {
                        _formKey.currentState?.validate();
                      },
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context,
                            signupController.phoneNode,
                            signupController.emailNode);
                      },
                    ),
                    MyTextFeild(
                      controller: signupController.emailController,
                      headingText: "Email Address",
                      hintText: "****@gmail.com",
                      prefixIcon: Iconsax.direct_copy,
                      focusNode: signupController.emailNode,
                      validator: Validator().validateEmail,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context,
                            signupController.emailNode,
                            signupController.passwordNode);
                      },
                      onChanged: (value) {
                        _formKey.currentState?.validate();
                      },
                    ),
                    Obx(() => signupController.isSocialAuth.value
                        ? const SizedBox.shrink()
                        : Column(
                            children: [
                              PasswordTextFeild(
                                controller: signupController.passwordController,
                                headingText: "Password",
                                hintText: "**********",
                                focusNode: signupController.passwordNode,
                                validator: Validator().validatePassword,
                                onSubmit: (p0) {
                                  Utils.fieldFocusChange(
                                      context,
                                      signupController.passwordNode,
                                      signupController.confirmPasswordNode);
                                },
                                onChanged: (value) {
                                  _formKey.currentState?.validate();
                                },
                              ),
                              PasswordTextFeild(
                                controller: signupController.confrimPasswordController,
                                headingText: "Confirm Password",
                                hintText: "***********",
                                prefixIcon: Iconsax.security_safe_copy,
                                focusNode: signupController.confirmPasswordNode,
                                onChanged: (value) {
                                  _formKey.currentState?.validate();
                                },
                                validator: (value) {
                                  return Validator().validateConfirmPassword(
                                    value: value,
                                    valController:
                                        signupController.passwordController.text,
                                  );
                                },
                              ),
                            ],
                          )),
                  ],
                ),
              ),
              // -- Accept T&C Check
              SizedBox(height: height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const CustomCheckbox(),
                  SizedBox(width: width * 0.04),
                  SizedBox(
                    width: width * 0.8,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Accept  ',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              color: Colors.transparent,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  offset: const Offset(0, -2),
                                )
                              ],
                            ),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              height: 1.9,
                              fontWeight: FontWeight.w500,
                              color: Colors.transparent,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColor.darkBlue,
                              shadows: const [
                                Shadow(
                                  color: AppColor.darkBlue,
                                  offset: Offset(0, -2),
                                )
                              ],
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(PrivacyAndPolicyScreen.routeName);
                              },
                          ),
                          TextSpan(
                            text: '  and  ',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              color: Colors.transparent,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  offset: const Offset(0, -2),
                                )
                              ],
                            ),
                          ),
                          TextSpan(
                            text: 'Terms and Conditions',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              height: 1.9,
                              fontWeight: FontWeight.w500,
                              color: Colors.transparent,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColor.darkBlue,
                              shadows: const [
                                Shadow(
                                  color: AppColor.darkBlue,
                                  offset: Offset(0, -2),
                                )
                              ],
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(TermsAndConditionsScreen.routeName);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.05),
              // -- SignUp Button
              CustomButton(
                text: "Create Account",
                fontSize: width * 0.045,
                vspacing: height * 0.02,
                fontWeight: FontWeight.w600,
                onTap: () => signupController.onSignUp(context, _formKey),
              ),
              SizedBox(height: height * 0.02),
              // -- Login With Social Options
              const LoginWithSocialWidget(),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
