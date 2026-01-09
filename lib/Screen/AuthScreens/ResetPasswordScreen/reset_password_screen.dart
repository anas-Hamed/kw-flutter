import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Components/my_text_field.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/HomeScreen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/BaseBloc/reset_password_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:flutter/services.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState
    extends BlocWidget<ResetPasswordScreen, ResetPasswordBloc> {
  TextEditingController _email = TextEditingController();
  TextEditingController _token = TextEditingController();
  TextEditingController _password = TextEditingController();
  TextEditingController _passwordConfirmation = TextEditingController();

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(Utils.primaryStatusBar());
    bloc = ResetPasswordBloc();
    super.initState();
  }

  @override
  stateHandler(BuildContext context, state) {
    resetState();
    if (state is LoadingData) {
      LoadingProgress.push(context);
    } else if (state is LoggedIn) {
      LoadingProgress.pop(context);
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => HomeScreen(),
      ));
    }
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyTextField(
              type: TextInputType.emailAddress,
              controller: _email,
              error: this.validation['email'],
              textDirection: TextDirection.ltr,
              label: 'email'.tr(),
            ),
            MyTextField(
              type: TextInputType.emailAddress,
              controller: _token,
              maxLines: 4,
              minLines: 3,
              error: this.validation['token'],
              textDirection: TextDirection.ltr,
              label: 'code'.tr(),
            ),
            MyTextField(
              label: 'password'.tr(),
              password: true,
              error: validation['password'],
              controller: _password,
            ),
            MyTextField(
              label: 'password_confirmation'.tr(),
              password: true,
              error: validation['password_confirmation'],
              controller: _passwordConfirmation,
            ),
            MyButton(
                onPress: () {
                  bloc.add(ResetPassword({
                    'email': _email.text,
                    'token': _token.text,
                    'password': _password.text,
                    'password_confirmation': _passwordConfirmation.text,
                  }));
                },
                label: 'save'.tr())
          ],
        ),
      ),
    );
  }

  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        systemOverlayStyle: Utils.primaryStatusBar(),
        title: Text(
          'reset_password'.tr(),
          style:
              TextStyle(color: MyColors.bgWhite, fontWeight: FontWeight.normal),
        ),
      ),
      body: SafeArea(child: child),
    );
  }

  @override
  Widget? loadingWidget() => null;
}
