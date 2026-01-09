import 'package:explorer_app/Components/keyboard_hide.dart';
import 'package:explorer_app/Components/my_text_field.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/AuthScreens/RegisterScreen/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:bloc_stuff/BaseBloc/auth_block.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/Models/Auth.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';
import 'package:easy_localization/easy_localization.dart' as L;

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({Key? key,}) : super(key: key);

  @override
  _UpdateProfileScreenState createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends BlocWidget<UpdateProfileScreen,AuthBloc> {

  final Auth auth = Auth.instance!;
  TextEditingController _name = TextEditingController();
  TextEditingController _email = TextEditingController();
  TextEditingController _phone = TextEditingController();
  TextEditingController _oldPassword = TextEditingController();
  TextEditingController _password = TextEditingController();
  TextEditingController _passwordConfirmation = TextEditingController();
  @override
  void initState() {
    bloc = AuthBloc.instance()!;
    _name.text = auth.user?.name ?? '';
    _email.text = auth.user?.email ?? '';
    _phone.text = auth.user?.phone ?? '';
    disposeBloc = false;
    super.initState();
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  stateHandler(BuildContext context, state) {
    if(state is LoadingData){
      LoadingProgress.push(context);
    }
    else{
      LoadingProgress.pop(context);
      if(state is Loaded){
        Utils.successToast(context, 'updated_message'.tr());
        _password.text = '';
        _oldPassword.text = '';
        _passwordConfirmation.text = '';
      }
      else if(state is ValidationError){
        Utils.errorToast(context, 'entries_error'.tr());
      }
      else if(state is LoadingError){
        Utils.errorToast(context, 'unknown_error'.tr());
      }
    }
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return KeyBoardHide(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('basic_info'.tr()),
                Divider(),
                Card(
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        MyTextField(
                          error: validation['name'] ,
                          label: 'name'.tr(),
                          controller: _name,
                          icon: Icons.account_circle_rounded,
                        ),
                        MyTextField(
                          textDirection: TextDirection.ltr,
                          error: validation['email'] ,
                          label: 'email'.tr(),
                          controller: _email,
                          icon: Icons.email,
                        ),
                        CustomPhone(controller: _phone, error: validation['phone'] ,
                          label: 'phone'.tr(),),
                        SizedBox(
                          width: SizeConfig.width,
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    MyColors.primaryColor)),
                            onPressed: () {
                              bloc.add(UpdateInfo({
                                "name" : _name.text,
                                "email" : _email.text,
                                "phone" : _phone.text,
                              }));
                            },
                            child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text('save'.tr())),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text('password'.tr()),
                Divider(),
                Card(
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        MyTextField(
                          error: validation['old_password'] ,
                          textDirection: TextDirection.ltr,
                          label: 'old_password'.tr(),
                          password: true,
                          controller: _oldPassword,
                          icon: Icons.lock,
                        ),
                        MyTextField(
                          textDirection: TextDirection.ltr,
                          error: validation['new_password'] ,
                          label: 'new_password'.tr(),
                          password: true,
                          controller: _password,
                          icon: Icons.lock,
                        ),
                        MyTextField(
                          error: validation['new_password'] ,
                          textDirection: TextDirection.ltr,
                          label: 'new_password_confirmation'.tr(),
                          password: true,
                          controller: _passwordConfirmation,
                          icon: Icons.lock,
                        ),
                        SizedBox(
                          width: SizeConfig.width,
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    MyColors.primaryColor)),
                            onPressed: () {
                              bloc.add(UpdatePassword({
                                "new_password" : _password.text,
                                "old_password" : _oldPassword.text,
                                "new_password_confirmation" : _passwordConfirmation.text
                              }));
                            },
                            child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text('save'.tr())),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }


  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
          title: Text('profile_update').tr()
      ),
      backgroundColor: Colors.grey[200],
      body: child,
    );
  }

  @override
  Widget? loadingWidget() => null;
}
