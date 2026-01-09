import 'dart:ui';
import 'package:explorer_app/Models/Setting.dart';
import 'package:explorer_app/Screen/AboutAppScreens/terms.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/choose_login_screen.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/login_screen.dart';
import 'package:explorer_app/Screen/TrustCompanyScreen/trust_company_screen.dart';
import 'package:share/share.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/AboutAppScreens/about_us.dart';
import 'package:explorer_app/Screen/AboutAppScreens/privacy_policy.dart';
import 'package:explorer_app/Screen/ContactUsScreen/contact_us_screen.dart';
import 'package:explorer_app/Screen/MyCompaniesScreen/my_companies_screen.dart';
import 'package:explorer_app/Screen/NotificationsScreen/notification_screen.dart';
import 'package:explorer_app/Screen/ProfileScreen/components/section_card.dart';
import 'package:explorer_app/Screen/ProfileScreen/update_profile.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:explorer_app/l10n//locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:bloc_stuff/BaseBloc/auth_block.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/Models/Auth.dart';
import 'package:explorer_app/Components/notification_counter.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends BlocWidget<ProfileScreen, AuthBloc> {
  dynamic _lang;

  @override
  void initState() {
    bloc = AuthBloc.instance()!;
    disposeBloc = false;
    super.initState();
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    _lang = this.context.locale.toString();
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  SizedBox(height: 8),
                  Text(
                    '${Auth.instance!.user?.name ?? ''}',
                    style: TextStyle(fontSize: 24),
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    width: SizeConfig.width / 2,
                    child: Auth.instance!.loggedIn
                        ? MyButton(
                            onPress: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => UpdateProfileScreen(),
                              ));
                            },
                            label: LocaleKeys.update_profile.tr())
                        : MyButton(
                            onPress: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => ChooseLoginScreen(
                                  redirect: '/profile',
                                ),
                              ));
                            },
                            label: 'login'.tr()),
                  ),
                ],
              ),
            ),
            SizedBox(height: 48),
            if (Auth.instance!.loggedIn)
              SectionCard(
                  title: LocaleKeys.my_companies.tr(),
                  description: LocaleKeys.my_companies_description.tr(),
                  widget: MyCompaniesScreen()),
            if (Auth.instance!.loggedIn)
              SectionCard(
                  title: 'trust_company_request'.tr(),
                  description: 'trust_company_request_description'.tr(),
                  widget: TrustCompanyScreen()),
            if (Auth.instance!.loggedIn)
              SectionCard(
                title: 'notifications'.tr(),
                description: 'notifications_description'.tr(),
                widget: NotificationsScreen(),
                extra: NotificationCounter(),
              ),
            SectionCard(
                title: LocaleKeys.language_setting.tr(),
                description: _lang == "ar"
                    ? LocaleKeys.arabic.tr()
                    : LocaleKeys.english.tr(),
                onTapped: showLangDialog),
            SectionCard(title: LocaleKeys.about_us.tr(), widget: AboutUs()),
            SectionCard(title: LocaleKeys.terms.tr(), widget: Terms()),
            SectionCard(
                title: LocaleKeys.privacy_policy.tr(), widget: PrivacyPolicy()),
            SectionCard(
                title: LocaleKeys.contact_us.tr(), widget: ContactUsScreen()),
            if (Setting.instance()!.googlePlay != null ||
                Setting.instance()!.appleStore != null)
              SectionCard(
                title: LocaleKeys.invite_friend.tr(),
                onTapped: () {
                  String text = 'download_app'.tr();
                  if (Setting.instance()!.googlePlay != null) {
                    text += "\n\n Google Play \n ${Setting.instance()!.googlePlay}";
                  }
                  if (Setting.instance()!.appleStore != null) {
                    text += "\n\n Apple Store \n ${Setting.instance()!.appleStore}";
                  }
                  Share.share(text);
                },
              ),
            if (Auth.instance!.loggedIn)
              SectionCard(
                  title: LocaleKeys.logout.tr(),
                  color: Colors.red,
                  onTapped: () {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text('logout_confirm'.tr()),
                            actions: [
                              TextButton(
                                  onPressed: () {
                                    bloc.add(Logout());
                                  },
                                  child: Text(
                                    'accept'.tr(),
                                    style: TextStyle(color: Colors.red),
                                  )),
                              TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text('cancel'.tr())),
                            ],
                          );
                        });
                  }),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  @override
  PreferredSizeWidget? appBarWidget() {
    return AppBar(
      centerTitle: true,
      leading: Center(),
      title: Text(
        LocaleKeys.setting.tr(),
        style: TextStyle(fontWeight: FontWeight.normal),
      ),
      elevation: 0,
    );
  }

  @override
  Widget parentWidget({child}) {
    return Scaffold(
        backgroundColor: MyColors.bgWhite,
        appBar: appBarWidget(),
        body: SafeArea(child: child));
  }

  @override
  Widget? loadingWidget() => null;

  showLangDialog() {
    showDialog(
        context: this.context,
        builder: (context) {
          return BackdropFilter(
              child: StatefulBuilder(
                builder: (context, setState) {
                  return AlertDialog(
                    scrollable: false,
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(LocaleKeys.language_preferences.tr()),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _lang = 'ar';
                            });
                          },
                          child: Row(
                            children: [
                              Radio(
                                  value: 'ar',
                                  groupValue: _lang,
                                  onChanged: (value) {
                                    setState(() {
                                      _lang = value;
                                    });
                                  }),
                              Text("${LocaleKeys.arabic.tr()}")
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _lang = 'en';
                            });
                          },
                          child: Row(
                            children: [
                              Radio(
                                  value: 'en',
                                  groupValue: _lang,
                                  onChanged: (value) {
                                    setState(() {
                                      _lang = value;
                                    });
                                  }),
                              Text("${LocaleKeys.english.tr()}")
                            ],
                          ),
                        ),
                        MyButton(
                            onPress: () async {
                              Navigator.of(context).pop();
                              await context.setLocale(Locale(_lang));
                              await BaseHelper.shared!
                                  .setString('locale', _lang);

                              try {
                                var res = await ApiController.get('setting');
                                Setting.init(res['data']);
                              } catch (e) {
                                Setting.init({});
                                print(e);
                              }
                            },
                            label: "${LocaleKeys.accept.tr()}")
                      ],
                    ),
                  );
                },
              ),
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5));
        });
  }
}
