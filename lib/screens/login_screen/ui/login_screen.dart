import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:provider/provider.dart';
import 'package:rep_visit/base/constants/app_colors.dart';
import 'package:rep_visit/base/ui/widgets/button_widget.dart';
import 'package:rep_visit/base/ui/widgets/custom_check_box.dart';
import 'package:rep_visit/base/ui/widgets/lang_switcher.dart';
import 'package:rep_visit/base/ui/widgets/loading_widget.dart';
import 'package:rep_visit/base/ui/widgets/shared_text_form_field.dart';
import 'package:rep_visit/base/ui/widgets/text_widget.dart';
import 'package:rep_visit/core/navigation_service/navigation_service.dart';
import 'package:rep_visit/screens/forget_password_screen/ui/forget_password_screen.dart';
import 'package:rep_visit/screens/login_screen/providers/login_provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoginPage();
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    var loginProvider = Provider.of<LoginProvider>(context, listen: false);
    return Scaffold(
      body: Container(
        color: AppColors.whiteColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 70,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        LoadingWidget.show();
                      },
                      child: TextWidget(
                        "welcome_back".tr(),
                        fontWeight: FontWeight.bold,
                        textSize: 24,
                        textColor: AppColors.fontColor,
                      ),
                    ),
                    const LangSwitcher()
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                InkWell(
                  onTap: () {
                    LoadingWidget.hide();
                  },
                  child: TextWidget(
                    "please_enter_a_form".tr(),
                    fontWeight: FontWeight.w500,
                    textSize: 14,
                    textColor: AppColors.fontColor,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Form(
                    child: Column(
                  children: [
                    SharedTextFormField(
                      label: "Email".tr(),
                      hint: "Enter your email".tr(),
                      controller: loginProvider.empCodeController,
                      textInputType: TextInputType.emailAddress,
                      onSubmitted: (v) {
                        FocusScope.of(context)
                            .requestFocus(loginProvider.passFocus);
                      },

                      focusNode: loginProvider.empFocus,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SharedTextFormField(
                      label: "pass".tr(),
                      hint: "enter_pass".tr(),
                      controller: loginProvider.passController,
                      isPassword: true,
                      focusNode: loginProvider.passFocus,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _rememberMeWidget(loginProvider),
                        InkWell(
                          onTap: () {
                            NavigationService.push(
                                 const ForgetPasswordScreen());
                          },
                          child: TextWidget(
                            "forget_pass".tr(),
                            textColor: AppColors.fontColor,
                            textSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Selector<LoginProvider, bool>(
                        builder: (context, provider, widget) {
                          return ButtonWidget(
                            text: "sign_in".tr(),
                            onTap: provider
                                ? () {
                                    loginProvider.makeLogin(
                                        loginProvider.empCodeController.text,
                                        loginProvider.passController.text,
                                        context);
                                  }
                                : () {},
                            textSize: 14,
                            borderColor: AppColors.grey200,
                            fontWeight: FontWeight.w700,
                            textColor: provider
                                ? AppColors.whiteColor
                                : AppColors.grey300,
                            backgroundColor: provider
                                ? AppColors.mainColor
                                : AppColors.grey100,
                          );
                        },
                        selector: (context, val) => val.checkValidate())
                  ],
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  _rememberMeWidget(LoginProvider loginProvider) {
    return Selector<LoginProvider, bool>(
        builder: (context, provider, widget) {
          return Row(
            children: [
              CustomCheckBox(
                  checkboxCallback: (val) {
                    loginProvider.setIsRememberMe(val ?? false);
                  },
                  isChecked: provider),
              const SizedBox(
                width: 4,
              ),
              TextWidget(
                "remember".tr(),
                fontWeight: FontWeight.w700,
                textSize: 14,
                textColor: AppColors.fontColor,
              )
            ],
          );
        },
        selector: (context, remember) => remember.isRememberMe);
  }
}


// [
// Row(
// children: [
// Container(
// height: 38.h,
// width: 38.w,
// decoration: BoxDecoration(
// borderRadius: BorderRadius.circular(11),
// color: AppColors.primary700,
// ),
// child: const Center(
// child: Icon(
// Icons.add,
// color: Colors.white,
// ),
// ),
// ),
// SizedBox(
// width: 0.02.sw,
// ),
// Text(
// "Rep Visit",
// style: TextStyle(color: Colors.black, fontSize: 18.sp, fontWeight: FontWeight.w900),
// ),
// const Spacer(),
// Container(
// padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
// decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), color: Colors.white),
// child: Row(
// children: [
// Icon(
// Icons.language,
// color: AppColors.primary700,
// ),
// SizedBox(
// width: 0.02.sw,
// ),
// Text(
// "EN",
// style: TextStyle(
// color: AppColors.primary700,
// ),
// ),
// ],
// ),
// )
// ],
// ),
// SizedBox(
// height: 0.05.sh,
// ),
// Text(
// "PROVIDER PORTAL",
// style: TextStyle(
// color: AppColors.primary700, letterSpacing: 2, fontWeight: FontWeight.bold, fontSize: 12.sp),
// ),
// SizedBox(
// height: 0.008.sh,
// ),
// Text(
// "Welcome Back",
// style: TextStyle(fontWeight: FontWeight.w900, fontSize: 25.sp),
// ),
// SizedBox(
// height: 0.006.sh,
// ),
// const Text(
// "Sign in to plan your visits and manage provider accounts.",
// style: TextStyle(color: Colors.grey),
// ),
// SizedBox(
// height: 0.02.sh,
// ),
// const Text(
// "Work Email",
// style: TextStyle(
// fontWeight: FontWeight.bold,
// ),
// ),
// SizedBox(
// height: 0.01.sh,
// ),
// TextFormField(
// controller: TextEditingController(),
// keyboardType: TextInputType.emailAddress,
// decoration: InputDecoration(
// prefixIcon: const Icon(
// Icons.email_outlined,
// color: Colors.grey,
// ),
// enabledBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(14),
// borderSide: BorderSide(color: Colors.grey[300]!),
// ),
// focusedBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(14),
// borderSide: BorderSide(color: Colors.grey[300]!),
// ),
// hintText: "your@email.com",
// hintStyle: const TextStyle(color: Colors.grey),
// ),
// ),
// SizedBox(
// height: 0.02.sh,
// ),
// const Text(
// "Password",
// style: TextStyle(
// fontWeight: FontWeight.bold,
// ),
// ),
// SizedBox(
// height: 0.01.sh,
// ),
// TextFormField(
// controller: TextEditingController(),
// keyboardType: TextInputType.emailAddress,
// decoration: InputDecoration(
// prefixIcon: const Icon(
// Icons.lock_outline_rounded,
// color: Colors.grey,
// ),
// enabledBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(14),
// borderSide: BorderSide(color: Colors.grey[300]!),
// ),
// focusedBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(14),
// borderSide: BorderSide(color: Colors.grey[300]!),
// ),
// hintText: "Enter your password",
// hintStyle: const TextStyle(color: Colors.grey),
// ),
// ),
// SizedBox(
// height: 0.01.sh,
// ),
// Row(
// children: [
// Checkbox.adaptive(
// value: true,
// onChanged: (value) {},
// activeColor: AppColors.primary700,
// shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
// ),
// const Spacer(),
// TextButton(onPressed: () {}, child: const Text("Forget?")),
// ],
// )
// ],