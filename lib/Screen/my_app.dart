import 'package:explorer_app/Components/notification_counter_bloc.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/BootScreen/boot_screen.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_create_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:bloc_stuff/BaseBloc/auth_block.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:overlay_support/overlay_support.dart';
import 'HomeScreen/home_screen.dart';
import 'package:bloc_stuff/Helpers/dio_instance.dart';

class MyApp extends StatelessWidget {
  final Widget home;

  const MyApp({Key? key, required this.home}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener(
        bloc: AuthBloc.instance()!,
        listener: (context, state) {
          if (state is LoggedOut) {
            NotificationCounterBloc.instance!.add(ClearCount());
            if (BaseHelper.globalKey!.currentState != null) {
              Navigator.of(BaseHelper.globalKey!.currentState!.context)
                  .pushReplacement(
                      MaterialPageRoute(builder: (context) => HomeScreen()));
            }
          } else if (state is LoggedIn) {
            saveFcmToken();
          }
        },
        child: OverlaySupport(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                colorScheme: ColorScheme.light(
                    primary: MyColors.primaryColor,
                    secondary: MyColors.accentColor
                ),
                fontFamily: 'Questv'),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            routes: {
              '/home': (_) => const HomeScreen(pageIndex: 0),
              '/categories': (_) => const HomeScreen(pageIndex: 1),
              '/favorite': (_) => const HomeScreen(pageIndex: 2),
              '/profile': (_) => const HomeScreen(pageIndex: 3),
              '/create-company': (_) => const CompanyCreateScreen(),
            },
            home: BootScreen(
              child: home,
            ),
            navigatorKey: BaseHelper.globalKey!,
          ),
        ));
  }

  void saveFcmToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    if (token != null) {
      try {
        await MyDio.instance!.post('user/save-fcm', data: {"token": token});
      } catch (e) {}
    }
  }
}
