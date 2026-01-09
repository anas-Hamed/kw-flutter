import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Components/my_text_field.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/AuthScreens/ResetPasswordScreen/reset_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/BaseBloc/forget_password_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:flutter/services.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';
class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({Key? key}) : super(key: key);

  @override
  _ForgetPasswordScreenState createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState
    extends BlocWidget<ForgetPasswordScreen, ForgetPasswordBloc> {
  TextEditingController _email = TextEditingController();

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(Utils.primaryStatusBar());
    bloc = ForgetPasswordBloc();
    super.initState();
  }
  @override
  stateHandler(BuildContext context, state) {
    resetState();
    if (state is LoadingData) {
      LoadingProgress.push(context);
    }
    else if(state is Loaded){
      LoadingProgress.pop(context);
      Utils.successToast(context, 'email_sended'.tr());
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => ResetPasswordScreen(),));
    }
  }
  @override
  Widget builderWidget(BuildContext context, state) {
    return Padding(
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
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              style: ButtonStyle(
                  padding: MaterialStateProperty.all(EdgeInsets.zero)),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ResetPasswordScreen(),));
              },
              child: Text('have_code'.tr()),
            ),
          ),
          MyButton(onPress: () {
            bloc.add(ForgetPassword(_email.text));
          }, label: 'send'.tr())
        ],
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
          'forget_password'.tr(),
          style:
              TextStyle(color: MyColors.bgWhite, fontWeight: FontWeight.normal),
        ),
      ),
      body: SafeArea(child: child),
    );
  }

  @override
  Widget? loadingWidget()  => null;
}
