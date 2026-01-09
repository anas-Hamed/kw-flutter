import 'package:explorer_app/Components/auth_header.dart';
import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Components/my_text_field.dart';
import 'package:explorer_app/Components/remember_me_switch.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/bloc/choose_login_bloc.dart';
import 'package:explorer_app/Screen/AuthScreens/RegisterScreen/register_screen.dart';
import 'package:explorer_app/Screen/AuthScreens/ForgetPasswordScreen/forget_password_screen.dart';
import 'package:explorer_app/Screen/HomeScreen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/BaseBloc/auth_block.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:flutter_bloc/flutter_bloc.dart';
class LoginScreen extends StatefulWidget {
  final String? redirect;
  final String? email;
  final String? password;

  const LoginScreen({Key? key, this.redirect, this.email, this.password})
      : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends BlocWidget<LoginScreen, AuthBloc> {
  TextEditingController _password = TextEditingController();
  TextEditingController _email = TextEditingController();
  bool rememberMe = true;

  @override
  void initState() {
    bloc = AuthBloc.instance()!;
    if (widget.email != null && widget.password != null) {
      _email.text = widget.email!;
      _password.text = widget.password!;
      bloc.add(Login(widget.email!, widget.password!));
    }
    disposeBloc = false;
    super.initState();
  }

  void resetState() {
    setState(() {
      this.validation = {};
    });
  }

  @override
  stateHandler(BuildContext context, state) {
    resetState();
    if (state is LoadingData) {
      LoadingProgress.push(context);
    } else if (state is LoggedIn) {
      LoadingProgress.pop(context);
      Navigator.of(context)
          .pushNamedAndRemoveUntil(widget.redirect ?? '/', (route) => false);
    }
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          MyTextField(
            type: TextInputType.emailAddress,
            controller: _email,
            error: this.validation['email'],
            textDirection: TextDirection.ltr,
            label: 'email'.tr(),
          ),
          MyTextField(
            label: 'password'.tr(),
            password: true,
            error: this.validation['password'],
            controller: _password,
            distance: 0,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RememberMeSwitch(
                onchange: (value) {
                  rememberMe = value;
                },
              ),
              TextButton(
                style: ButtonStyle(
                    padding: MaterialStateProperty.all(EdgeInsets.zero)),
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ForgetPasswordScreen(),
                      ));
                },
                child: Text('forget_password'.tr()),
              )
            ],
          ),
          MyButton(
              onPress: () {
                bloc.add(
                    Login(_email.text, _password.text, rememberMe: rememberMe));
              },
              label: 'login'.tr()),
          if(ChooseLoginBloc.accounts.length > 0)MyButton(
              onPress: () {
                BlocProvider.of<ChooseLoginBloc>(context).add(ShowSavedAccountsScreen());
              },
              label: 'show_saved_accounts'.tr()),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('dont_have_account'.tr()),
              SizedBox(
                width: 8,
              ),
              TextButton(
                style: ButtonStyle(
                    padding: MaterialStateProperty.all(EdgeInsets.zero)),
                onPressed: () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => RegisterScreen(
                      redirect: widget.redirect ?? '/',
                    ),
                  ));
                },
                child: Text('register'.tr()),
              ),
            ],
          ),
          SizedBox(
            height: 24,
          ),
          ElevatedButton(
              style: ButtonStyle(
                  backgroundColor:
                      MaterialStateProperty.all(MyColors.accentColor),
                  elevation: MaterialStateProperty.all(0)),
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (route) => false);
              },
              child: Text('skip'.tr()))
        ],
      ),
    );
  }

  @override
  Widget parentWidget({child}) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'login'.tr(),
            style: TextStyle(
                color: MyColors.bgWhite, fontWeight: FontWeight.normal),
          ),
          backgroundColor: MyColors.primaryColor,
          elevation: 0,
        ),
        body: SingleChildScrollView(
        child: Column(
        children: [
        AuthHeader(),
    child])));
  }

  @override
  Widget? loadingWidget() => null;
}
