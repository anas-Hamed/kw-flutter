
import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:explorer_app/Models/LocalNotification.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:explorer_app/Components/notification_counter_bloc.dart';
class NotificationCard extends StatefulWidget {
  final LocalNotification notification;
  const NotificationCard(this.notification, {Key? key}) : super(key: key);

  @override
  _NotificationCardState createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard> {
  bool reading = false;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: SizeConfig.width,
        child: Card(
          elevation: 0,
          color: widget.notification.readAt == null  ? Colors.yellow.withOpacity(0.4) : Colors.white,
          child: InkWell(
            onTap: _read,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 16),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${widget.notification.data!.title}",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4,),
                      Text(
                        "${widget.notification.data!.body}",
                        style:
                        TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
                      ),
                      Text( "${DateFormat('yyyy-MM-dd H:mm').format(DateTime.parse(widget.notification.createdAt!))}",
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold,color: Colors.grey),
                      )
                    ],
                  ),
                  if(widget.notification.readAt == null) SizedBox(
                    width: 40,
                    height: 40,
                    child: reading ? CircularProgressIndicator():Center(
                      child: Container(
                        width: 15,
                        height: 15,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.grey
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ));
  }

  Future _read() async {
    try{
      setState(() {
        reading = true;
      });
      var res = await ApiController.post('notifications/makeAsRead/${widget.notification.id}');
      if (res['success']) {
        widget.notification.readAt = "${Timeline.now }";
        NotificationCounterBloc.instance!.add(DecreaseCount());
      }
      setState(() {
        reading = false;
      });
      return;
    }
    catch(e){
      setState(() {
        reading = false;
      });
      return;
    }
  }
}

