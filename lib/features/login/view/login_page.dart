import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mt_patient_app/core/utils/shared/component/widgets/custom_text.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/config/styles/colors.dart';
import '../../../core/utils/shared/component/widgets/custom_textfield.dart';
import '../../../core/utils/shared/constant/assets_path.dart';
import '../controller/login_controler.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: ChangeNotifierProvider(
        create: (context) => LoginProvider(),
        child: Consumer<LoginProvider>(
          builder: (context, provider, child) {
            final mediaQuery = MediaQuery.of(context);
            final width = mediaQuery.size.width;
            final height = mediaQuery.size.height;

            return SingleChildScrollView(
              child: SizedBox(
                height: height,
                width: width,
                child: Column(
                  children: [
                    SizedBox(
                      height: 217,
                      width: width,
                      child: Stack(
                        children: [
                          // Background overlay
                          Container(
                            color: Colors.black.withOpacity(0.6),
                            width: double.infinity,
                            height: double.infinity,
                          ),

                          // Background image
                          Image.asset(
                            height: 217,
                            width: width,
                            AssetsPath.loginFrame,
                            fit: BoxFit.fill,
                          ),

                          // App logo
                          Center(
                            child: Image.asset(
                              height: 84,
                              width: 80,
                              AssetsPath.appLogo,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            const CustomText(
                              text: "Login or register to book \nyour appointments",
                              fontFamily: "poppinsSemiBold",
                              color: AppColor.txtColorMain,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),

                            const SizedBox(height: 30),

                            const CustomText(
                              text: "Email",
                              fontFamily: "poppinsRegular",
                              color: AppColor.txtColorMain,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 6),
                            SizedBox(
                              height: 50,
                              width: width,
                              child: CustomTextField(
                                labelTxt: "Enter email",
                                hintTxt: "Enter email",
                                controller: provider.emailController,
                                keyboardType: TextInputType.emailAddress, // Changed from number to email
                                labelTxtStyle: const TextStyle(
                                  fontSize: 12,
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "poppinsRegular",
                                ),
                                hintTxtStyle: const TextStyle(
                                  fontSize: 12,
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "poppinsRegular",
                                ),
                                onChanged: (value) {},
                              ),
                            ),

                            const SizedBox(height: 25),
                            const CustomText(
                              text: "Password",
                              fontFamily: "poppinsRegular",
                              color: AppColor.txtColorMain,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 6),
                            SizedBox(
                              height: 50,
                              width: width,
                              child: CustomTextField(
                                labelTxt: "Enter Password",
                                hintTxt: "Enter password",
                                controller: provider.passwordController,
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: provider.passwordVisible,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    provider.passwordVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: AppColor.dividerColor,
                                  ),
                                  onPressed: provider.updateVisibility,
                                ),
                                labelTxtStyle: const TextStyle(
                                  fontSize: 12,
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "poppinsRegular",
                                ),
                                hintTxtStyle: const TextStyle(
                                  fontSize: 12,
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "poppinsRegular",
                                ),
                                onChanged: (value) {},
                              ),
                            ),

                            const SizedBox(height: 50),

                            Material(
                              borderRadius: BorderRadius.circular(8),
                              elevation: 4,
                              child: InkWell(
                                onTap: () => _handleLogin(provider, context),
                                borderRadius: BorderRadius.circular(8),
                                child: Ink(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: AppColor.btnColor,
                                  ),
                                  child: provider.loading
                                      ? const Center(
                                    child: SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                      : const CustomText(
                                    text: 'Login',
                                    textAlign: TextAlign.center,
                                    fontFamily: "poppinsRegular",
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: RichText(
                          text: TextSpan(
                            text: "By creating or logging into an account you are agreeing with our ",
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColor.txtColorMain,
                              fontFamily: "poppinsRegular",
                            ),
                            children: [
                              TextSpan(
                                text: "Terms and Conditions",
                                style: TextStyle(color: AppColor.btnColor), // Using existing color
                              ),
                              const TextSpan(
                                text: " and ",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColor.txtColorMain,
                                  fontFamily: "poppinsRegular",
                                ),
                              ),
                              TextSpan(
                                text: "Privacy Policy",
                                style: TextStyle(color: AppColor.btnColor), // Using existing color
                              ),
                              const TextSpan(
                                text: ".",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColor.txtColorMain,
                                  fontFamily: "poppinsRegular",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _handleLogin(LoginProvider provider, BuildContext context) {
    final email = provider.emailController.text.trim();
    final password = provider.passwordController.text.trim();

    if (email.isEmpty) {
      _showToast('Email should not be empty');
    } else if (password.isEmpty) {
      _showToast('Password should not be empty');
    } else {
      provider.loginApi(email: email, password: password, context: context);
    }
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}