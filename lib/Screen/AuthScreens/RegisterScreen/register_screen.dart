import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Components/my_text_field.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/choose_login_screen.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:flutter/services.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/BaseBloc/register_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:explorer_app/Components/double_click_to_close.dart';

import '../../../Components/auth_header.dart';
class RegisterScreen extends StatefulWidget {
  final String? redirect;

  const RegisterScreen({Key? key, this.redirect}) : super(key: key);

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends BlocWidget<RegisterScreen, RegisterBloc> {
  TextEditingController _name = TextEditingController();
  TextEditingController _email = TextEditingController();
  TextEditingController _phone = TextEditingController();
  TextEditingController _password = TextEditingController();
  TextEditingController _passwordConfirmation = TextEditingController();
  bool loading = false;
  String initialCountry = 'KW';
  PhoneNumber number = PhoneNumber(isoCode: 'KW');

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(Utils.primaryStatusBar());
    bloc = RegisterBloc();
    super.initState();
  }

  void resetState() {
    setState(() {
      loading = false;
      validation = {};
    });
  }

  @override
  stateHandler(BuildContext context, state) {
    resetState();
    if (state is LoadingData) {
      LoadingProgress.push(context);
    } else if (state is LoggedIn) {
      LoadingProgress.pop(context);
      Navigator.pushNamedAndRemoveUntil(
          context, widget.redirect ?? '/', (r) => false);
    }
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return SingleChildScrollView(
      child: Column(
        children: [

          AuthHeader(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                MyTextField(
                  label: 'الاسم',
                  controller: _name,
                  error: validation['name'],
                ),
                MyTextField(
                  label: 'email'.tr(),
                  controller: _email,
                  textDirection: TextDirection.ltr,
                  error: validation['email'],
                  type: TextInputType.emailAddress,
                  hint: 'example@example.com',
                ),
                MyTextField(
                  type: TextInputType.phone,
                  textDirection: TextDirection.ltr,
                  label: 'phone'.tr(),
                  controller: _phone,
                  error: validation['phone'],
                ),
                MyTextField(
                  label: 'password'.tr(),
                  controller: _password,
                  password: true,
                  error: validation['password'],
                ),
                MyTextField(
                  label: 'password_confirmation'.tr(),
                  controller: _passwordConfirmation,
                  password: true,
                  error: validation['password_confirmation'],
                ),
                MyButton(
                    onPress: () {
                      bloc.add(Register(
                        name: _name.text,
                        email: _email.text,
                        phone: _phone.text,
                        password: _password.text,
                        passwordConfirmation: _passwordConfirmation.text,
                      ));
                    },
                    label: 'register'.tr()),
                SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('have_account'.tr()),
                    SizedBox(
                      width: 8,
                    ),
                    TextButton(
                      style: ButtonStyle(
                          padding: MaterialStateProperty.all(EdgeInsets.zero)),
                      onPressed: () {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => ChooseLoginScreen()));
                      },
                      child: Text('login'.tr()),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget parentWidget({child}) {
    return Scaffold(
      backgroundColor: MyColors.bgWhite,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'register'.tr(),
          style:
              TextStyle(color: MyColors.bgWhite, fontWeight: FontWeight.normal),
        ),
        backgroundColor: MyColors.primaryColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Navigator.of(context).canPop() ? child : DoubleClickToClose(child: child),
      ),
    );
  }

  @override
  Widget? loadingWidget() => null;
}

class CustomPhone extends StatelessWidget {
  const CustomPhone({
    Key? key,
     this.controller,
    required this.label,
    this.error, this.required, this.onChange, this.value,
  }) : super(key: key);
  final bool? required ;
  final String label;
  final String? error;
  final String? value;
  final TextEditingController? controller;
  final Function(String)? onChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('$label'),
            if(required == true) Text('*',style: TextStyle(color: Colors.red),)
          ],
        ),
        SizedBox(height: 4),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
              border: error != null ? Border.all(color: Colors.red) : null,
              color: MyColors.bgGreyAccent,
              borderRadius: BorderRadius.circular(8)),
          child: InternationalPhoneNumberInput(
              scrollPadding: EdgeInsets.zero,
              spaceBetweenSelectorAndTextField: 0,
              countries: ['KW'],
              initialValue:
                  PhoneNumber(phoneNumber: value, isoCode: 'KW'),
              onInputChanged: (PhoneNumber number) {
                if(onChange != null){
                  onChange!(number.phoneNumber!);
                }
              },
              autoValidateMode: AutovalidateMode.disabled,
              selectorTextStyle: TextStyle(color: Colors.black),
              formatInput: false,
              keyboardType:
                  TextInputType.numberWithOptions(signed: true, decimal: true),
              inputBorder: OutlineInputBorder(),
              inputDecoration: InputDecoration(
                hintText: "$label",
                hintStyle: TextStyle(fontSize: 13),
                border: OutlineInputBorder(borderSide: BorderSide.none),
                contentPadding: EdgeInsets.all(8),
                fillColor: MyColors.bgGreyAccent,
                filled: true,
              )),
        ),
        if (error != null) SizedBox(height: 4),
        if (error != null)
          Text(
            '$error',
            style: TextStyle(color: Colors.red, fontSize: 12),
          ),
        SizedBox(height: 16),
      ],
    );
  }
}
