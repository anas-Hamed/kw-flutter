import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:explorer_app/Models/LocalNotification.dart';
class NotificationsBloc extends BaseBloc<BaseEvent,BaseState>{
  final ApiController<LocalNotification> _api = ApiController<LocalNotification>('notifications',fromJson: (json) => LocalNotification.fromJson(json));
  int offset = 0;
  int limit = 12;

  NotificationsBloc() : super(LoadingData()){
    on<Load>((event, emit) async {
      emit(LoadingData());
      try{
        this._api.data = {...this._api.data,"offset": offset,'limit': limit};
        List<LocalNotification>? notifications = await _api.list();
        emit(Loaded(notifications));
        offset += limit;
      }catch(e){
        emit(LoadingError());
      }
    });
    on<LoadMore>((event, emit) async {
      emit(LoadingMore());
      try{
        offset += limit;
        this._api.data = {...this._api.data,"offset": offset,'limit': limit};
        List<LocalNotification>? notifications = await this._api.list();
        emit(Loaded(notifications));
      }catch(e){
        emit(LoadingError());
      }
    });
  }


}