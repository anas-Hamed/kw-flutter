import 'dart:async';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
class ContactUsScreenBloc extends BaseBloc<BaseEvent, BaseState> {
  ContactUsScreenBloc() : super(LoadingData()){
    on<Load>((event, emit) async {
      emit(LoadingData());
      try{
        await ApiController.post('contact-us',query:event.data);
        emit(Loaded(null));
      }catch(e){
        throw e;
      }
    });
  }
}
