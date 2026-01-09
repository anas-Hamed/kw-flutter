import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Components/my_text_field.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/AuthScreens/RegisterScreen/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'Bloc/contact_us_screen_bloc.dart';
import 'package:easy_localization/easy_localization.dart' as Localization;
class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({Key? key}) : super(key: key);

  @override
  _ContactUsScreenState createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends BlocWidget<ContactUsScreen,ContactUsScreenBloc> {
  TextEditingController _name = TextEditingController();
  TextEditingController _phone = TextEditingController();
  TextEditingController _email = TextEditingController();
  TextEditingController _message = TextEditingController();
  @override
  void initState() {
    bloc = ContactUsScreenBloc();
    super.initState();
  }

  @override
  stateHandler(BuildContext context, state) {
    if(state is LoadingData){
      LoadingProgress.push(context);
    }
    else if(state is Loaded){
      _name.text = '';
      _phone.text = '';
      _email.text = '';
      _message.text = '';
      Utils.successToast(context,'message_send'.tr());
      LoadingProgress.pop(context);
    }
  }
    @override
  Widget builderWidget(BuildContext context, state) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            MyTextField(
              label: 'name'.tr(),
              error: validation['name'],
              controller: _name,
            ),
            MyTextField(
              label: 'phone'.tr(),
              textDirection: TextDirection.ltr,
              type: TextInputType.phone,
              controller: _phone,error: validation['phone']),
            MyTextField(
              label: 'email'.tr(),
              controller: _email,
                error: validation['email'],
              textDirection: TextDirection.ltr,
              type: TextInputType.emailAddress,
              hint: 'example@example.com',
            ),
            MyTextField(
              label: 'message'.tr(),
              controller: _message,
              error: validation['message'],
              minLines: 4,
              maxLines: 5,
            ),
            SizedBox(
              height: 24,
            ),
            MyButton(onPress: (){
              bloc.add(Load({
                "name" : _name.text,
                "email" : _email.text,
                "phone" : _phone.text,
                "message" : _message.text
              }));
            }, label: 'send'.tr())
          ],
        ),
      ),
    );
  }

  @override
  Widget? loadingWidget() => null;

  @override
  PreferredSizeWidget? appBarWidget() {
    return AppBar(
      title: Text('contact_us'.tr(),style: TextStyle(fontWeight: FontWeight.normal),),
      backgroundColor: MyColors.primaryColor,
      centerTitle: true,
    );
  }


}