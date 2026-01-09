import 'dart:async';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_stuff/Models/Auth.dart';

abstract class NotificationCounterEvent {}

class UpdateCount extends NotificationCounterEvent {}

class DecreaseCount extends NotificationCounterEvent {}
class ClearCount extends NotificationCounterEvent {}
class IncreaseCount extends NotificationCounterEvent {}

abstract class NotificationCounterState {}

class CartCounterInitial extends NotificationCounterState {}

class CountUpdated extends NotificationCounterState {
  int count;

  CountUpdated(this.count);
}

class NotificationCounterBloc
    extends Bloc<NotificationCounterEvent, NotificationCounterState> {
  NotificationCounterBloc._() : super(CartCounterInitial()){
    on<UpdateCount>((event, emit) => updateCount(emit));
    on<DecreaseCount>((event, emit) => decreaseCount(emit));
    on<IncreaseCount>((event, emit) => increaseCount(emit));
    on<ClearCount>((event, emit) => clearCount(emit));
  }
  static int unReadCount = 0;

  static NotificationCounterBloc? _instance;

  static NotificationCounterBloc? get instance {
    if (_instance == null) _instance = NotificationCounterBloc._();
    return _instance;
  }



    updateCount(emit) async*{
    if (Auth.instance!.loggedIn) {
      try {
        var res = await ApiController.get('notifications/numberUnread');
        if (res['success']) {
          unReadCount = res['data'];
          emit(CountUpdated(unReadCount));
        }

      } catch (e) {
        print(e);
      }
    }
  }

  decreaseCount(emit) async*{
    unReadCount--;
    emit(CountUpdated(unReadCount));
  }

   increaseCount(emit) async*{
     unReadCount++;
     emit(CountUpdated(unReadCount));
   }

   clearCount(emit)async* {
     unReadCount = 0;
     emit(CountUpdated(unReadCount));
   }

}
