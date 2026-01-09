import 'dart:async';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';



class IndexScreenBloc extends BaseBloc<BaseEvent, BaseState> {
  IndexScreenBloc() : super(LoadingData()){
    on<Load>((event, emit) async {
      emit( LoadingData());
      try{
        var data = await ApiController.get('main');
        emit(Loaded(data['data'])) ;
      }catch(e){
        emit(LoadingError()) ;
      }
    });
  }


}
