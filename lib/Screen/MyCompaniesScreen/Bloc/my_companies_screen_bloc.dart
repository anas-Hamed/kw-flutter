import 'dart:async';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:explorer_app/Models/Company.dart';

class MyCompaniesScreenBloc extends BaseBloc<BaseEvent, BaseState> {

  final ApiController<Company> _api = ApiController<Company>('company/mine',fromJson: (json) => Company.fromJson(json));
  int offset = 0;
  int limit = 12;
  MyCompaniesScreenBloc() : super(LoadingData()){
    on<LoadAll>((event, emit) async {
      try{
        this._api.data = {...this._api.data,"offset": offset,'limit': limit};
        List<Company>? companies = await _api.list();
        emit(Loaded(companies));
        offset += limit;
      }catch(e){
        throw e;
      }
    });
    on<LoadMore>((event, emit) async {
      emit(LoadingMore());
      try{
        offset += limit;
        this._api.data = {...this._api.data,"offset": offset,'limit': limit};
        List<Company>? companies = await this._api.list();
        emit(Loaded(companies));
      }catch(e){
        print(e);
        emit(LoadingError());
      }
    });
  }
}
