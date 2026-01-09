import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/choose_login_screen.dart';
import 'package:explorer_app/firebase_options.dart';
import 'package:explorer_app/l10n/codegen_loader.g.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:flutter/services.dart';
import 'package:overlay_support/overlay_support.dart';
import 'Components/notification_counter_bloc.dart';
import 'Screen/AuthScreens/LoginScreen/login_screen.dart';
import 'Screen/CompanyScreens/company_show_screen.dart';
import 'Screen/HomeScreen/home_screen.dart';
import 'Screen/PageViewerScreen/page_viewer_screen.dart';
import 'Screen/my_app.dart';
import 'package:dio/dio.dart';
import 'package:bloc_stuff/BaseBloc/auth_block.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/Models/Auth.dart';
import 'package:bloc_stuff/Helpers/dio_instance.dart';
import 'package:explorer_app/Models/Setting.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';

late FirebaseMessaging _firebaseMessaging;
late Widget homeWidget;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();


  await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  await BaseHelper.init(
    domain: 'https://kuwaitexplorer.com/api/',
    // domain: 'http://192.168.31.13:8000/api/',
    // domain: 'http://192.168.31.13:8000/api/',
  );
  MyDio.instance!.interceptors.add(
      InterceptorsWrapper(onError: errorHandler, onRequest: requestHandler));

  await initSettings();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    await initAppOffNotifications();
    await initNotifications();
  } catch (e) {}
  NotificationCounterBloc.instance!.add(UpdateCount());



  homeWidget = await chooseScreen();

  runApp(EasyLocalization(
    child: MyApp(home: homeWidget),
    supportedLocales: [
      Locale('ar'),
      Locale('en'),
    ],
    assetLoader: CodegenLoader(),
    path: 'l10n',
    fallbackLocale: Locale('ar'),
  ));
}


void _handleMessage(RemoteMessage message) {
  NotificationCounterBloc.instance!.add(UpdateCount());
  if ((message.data['type'] ==
              'App\\Notifications\\AdminApproveCompanyNotificationForUser' ||
          message.data['type'] ==
              'App\\Notifications\\CompanyTrustedNotificationForUser' ||
          message.data['type'] ==
              'App\\Notifications\\CompanyUpdatesApprovedNotificationForUser') &&
      message.data['id'] != null) {
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      Navigator.of(BaseHelper.globalKey!.currentContext!)
          .pushReplacement(MaterialPageRoute(
        builder: (context) =>
            CompanyShowScreen(id: int.parse(message.data['id'])),
      ));
    });
  }
}

void _listenMessage(RemoteMessage event) {
  NotificationCounterBloc.instance!.add(IncreaseCount());
  showSimpleNotification(
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              event.data['title'],
              style: TextStyle(fontSize: 18),
            ),
            Text(event.data['body']),
          ],
        ),
      ),
      background: Colors.white,
      contentPadding: EdgeInsets.all(8));
}

Future<void> initAppOffNotifications() async {
  FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  RemoteMessage? remoteMessage =
      await FirebaseMessaging.instance.getInitialMessage();
  if (remoteMessage != null) {
    _handleMessage(remoteMessage);
  }
}

Future<void> initNotifications() async {

  _firebaseMessaging = FirebaseMessaging.instance;

  NotificationSettings notificationSettings =
      await _firebaseMessaging.requestPermission(
          alert: true,
          announcement: false,
          badge: true,
          carPlay: false,
          criticalAlert: false,
          provisional: false,
          sound: true);
  if (notificationSettings.authorizationStatus ==
      AuthorizationStatus.authorized) {
    if (Auth.instance!.loggedIn) {
      String? token = await _firebaseMessaging.getToken();
      if (token != null) {
        try {
          await MyDio.instance!.post('user/save-fcm', data: {"token": token});
        } catch (e) {}
      }
    }

    FirebaseMessaging.onMessage.listen(_listenMessage);
  }
}
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {

  await Firebase.initializeApp();

  _handleMessage(message);
}
void errorHandler(DioError e, ErrorInterceptorHandler handler) {
  if (e.response?.statusCode == 401 &&
      e.response?.requestOptions.path.contains('login') == false &&
      e.response?.requestOptions.path
          .contains('notifications/numberUnread') ==
          false) {
    AuthBloc.instance()!.add(Logout());
  }
  return handler.next(e);
}

void requestHandler(RequestOptions options, RequestInterceptorHandler handler) {
  String _locale = 'ar';

  _locale = Platform.localeName.split("_")[0];

  options.headers['locale'] = BaseHelper.shared!.getString('locale') ?? _locale;
  return handler.next(options);
}

Future<void> initSettings() async {
  try {
    var res = await ApiController.get('setting');
    Setting.init(res['data']);
  } catch (e) {
    Setting.init({});
  }
}

Future<Widget> chooseScreen() async {
  bool? pageViewShow = BaseHelper.shared!.getBool('page_view');
  if (pageViewShow == false || pageViewShow == null) {
    return PageViewerScreen();
  } else {
    if (Auth.instance!.loggedIn) {
      return HomeScreen();
    } else {
      return ChooseLoginScreen(redirect: '/home');
    }
  }
}
