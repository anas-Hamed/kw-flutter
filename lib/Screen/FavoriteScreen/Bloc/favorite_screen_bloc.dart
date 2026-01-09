import 'dart:async';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:explorer_app/Models/Company.dart';
class FavoriteScreenBloc extends BaseBloc<BaseEvent, BaseState> {

  final ApiController<Company> _api = ApiController<Company>('favorite',fromJson: (json) => Company.fromJson(json));
  int offset = 0;
  int limit = 12;
  FavoriteScreenBloc() : super(LoadingData()){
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

  }

}
