import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:security_system/core/data/sharepref/app_share_pref.dart';
import 'package:security_system/core/extension/extension.dart';
import 'package:security_system/core/network/api_state.dart';
import 'package:security_system/core/provider/providers.dart';
import 'package:security_system/core/widget/w_text_form_field.dart';
import 'package:security_system/features/auth/network/response_model/login_response.dart';
import 'package:security_system/features/auth/presentation/login_controller.dart';
import 'package:security_system/router.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  late final FocusNode _focusNodePhoneNumber;
  late final FocusNode _focusNodePassword;

  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _focusNodePhoneNumber = FocusNode();
    _focusNodePassword = FocusNode();
  }

  void onClickLogin() {
    FocusScope.of(context).unfocus();
    final isEmptyPhoneNumber =
        _phoneNumberController.text.isEmpty || _phoneNumberController.text.trim().isEmpty;
    final isEmptyPassword = _passwordController.text.isEmpty ||
        _passwordController.text.trim().isEmpty;
    if ( isEmptyPhoneNumber || isEmptyPassword) {
      if (isEmptyPhoneNumber){
        FocusScope.of(context).requestFocus(_focusNodePhoneNumber);
      }
      else if (isEmptyPassword){
        FocusScope.of(context).requestFocus(_focusNodePassword);
      }
      return;
    }
    ref
        .read(loginControllerProvider.notifier)
        .login(_phoneNumberController.text, _passwordController.text);
  }

  @override
  void dispose() {
    _focusNodePhoneNumber.dispose();
    _focusNodePassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(loginControllerProvider, (previous, next) {
      if (next.isLoading) {
        context.showLoadingDialog();
      } else {
        context.hideLoadingDialog();
      }
      switch (next.value) {
        case null:
          break;
        case APISuccessState():
          final loginResponse =
              (next.value as APISuccessState).data as LoginResponse;
          final sharedPrefs = ref.watch(appSharePrefProvider);
          sharedPrefs.saveInt(key: AppSharePrefKey.userId, value: loginResponse.userId ?? 0);
          context.go(AppRoute.home.getPath);
          break;
        case APIOtpState():
          break;
        case APIErrorState():

          break;
      }
    });
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40),
                  Text(
                    "Chào mừng trở lại 👋",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Đăng nhập để tiếp tục sử dụng ứng dụng",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 52),
                  Consumer(builder: (context, widget, _) {
                    return WTextFormField.fromType(
                      title: "Email",
                      type: WTextFormFieldType.email,
                      textInputAction: TextInputAction.next,
                      controller: _phoneNumberController,
                      focusNode: _focusNodePhoneNumber,
                      hint: "Email",
                    );
                  }),
                  SizedBox(height: 20),
                  Consumer(builder: (context, widget, _) {
                    return WTextFormField.fromType(
                      title: "Mật khẩu",
                      type: WTextFormFieldType.password,
                      textInputAction: TextInputAction.done,
                      controller: _passwordController,
                      focusNode: _focusNodePassword,
                      hint: "Mật khẩu",
                    );
                  }),
                  SizedBox(height: 20),
                  Consumer(builder: (context, widget, _) {
                    return SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () => onClickLogin(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green
                        ),
                        child: Text(
                          "Đăng nhập",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ));
  }
}