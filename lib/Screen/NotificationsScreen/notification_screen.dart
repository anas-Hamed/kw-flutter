import 'package:explorer_app/Components/notification_counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/list_bloc_widget.dart';
import 'Bloc/notification_bloc.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'components/notification_card.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  _NotificationsScreenState createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ListBlocWidget<NotificationsScreen,NotificationsBloc> {

  bool readingAll = false;
  @override
  void initState() {
    bloc = NotificationsBloc();
    bloc.add(Load(null));
    super.initState();
  }
  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        title: Text('notifications'.tr(),style: TextStyle(fontWeight: FontWeight.normal)),
        centerTitle: true,
        actions: [
           IconButton(icon:readingAll ?  CircularProgressIndicator() : Icon(Icons.check), onPressed: _readAll)
        ],
      ),
      body: SafeArea(
        child: child,
      ),
    );
  }
  @override
  Widget emptyResult() => Text("${'no_result'.tr()}");
  @override
  Widget allLoadedWidget() => Text("${'all_loaded'.tr()}");
  Widget itemCard(data) => NotificationCard(data);
  Future _readAll() async {
    try{
      setState(() {
        readingAll = true;
      });
      var res = await ApiController.post('notifications/makeAllAsRead');
      if (res['success']) {
        bloc.offset = 0;
        data = [];
        setState(() {
          readingAll = false;
        });
        bloc.add(Load(null));
        NotificationCounterBloc.instance!.add(UpdateCount());
      }

      return;
    }
    catch(e){
      setState(() {
        readingAll = false;
      });
      return;
    }
  }
}