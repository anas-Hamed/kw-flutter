import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'notification_counter_bloc.dart';

class NotificationCounter extends StatefulWidget {
  const NotificationCounter({Key? key}) : super(key: key);

  @override
  _NotificationCounterState createState() => _NotificationCounterState();
}

class _NotificationCounterState extends State<NotificationCounter> {
  NotificationCounterBloc _bloc = NotificationCounterBloc.instance!;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationCounterBloc,NotificationCounterState>(
        bloc: _bloc,
        builder: (context, state) {
          if(state is CountUpdated && state.count > 0){
            return Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(100)
                ),
                child: Center(child: Text("${state.count}",style: TextStyle(fontSize: 10,color: Colors.white),)));
          }
          return  Container();
        });
  }
}
