import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Setting.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_html/flutter_html.dart';
class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.bgWhite,
      appBar: AppBar(
        centerTitle: true,
        title: Text(LocaleKeys.privacy_policy.tr(),style: TextStyle(fontWeight: FontWeight.normal),),

        elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios), onPressed: (){
          Navigator.of(context).pop();
        }),
      ),
      body: SafeArea(
        child: SingleChildScrollView(

            physics: BouncingScrollPhysics(),
            child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Html(
            data: Setting.instance()!.terms,
          ),        )),
      ),
    );
  }
}
