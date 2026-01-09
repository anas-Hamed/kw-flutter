import 'dart:async';

import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';

import 'package:explorer_app/Models/Category.dart';
class CategoryBloc extends BaseBloc<BaseEvent, BaseState> {

  final ApiController<Category> _api = ApiController<Category>('category',fromJson: (json) => Category.fromJson(json));
  int offset = 0;
  int limit = 12;
  CategoryBloc() : super(LoadingData()){
    on<LoadAll>((event, emit) async {
      try{
        this._api.data = {...this._api.data,"offset": offset,'limit': limit};
        List<Category>? categories = await _api.list();
        emit(Loaded(categories));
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
        List<Category>? categories = await this._api.list();
        emit(Loaded(categories));
      }catch(e){
        print(e);
        emit(LoadingError());
      }
    });
    on<Load>((event, emit) async{
      try{
        this._api.data = {...this._api.data,"offset": offset,'limit': limit};
        Category? category = await _api.show(event.data);
        emit(Loaded(category!.children)) ;
      }catch(e){
        emit(LoadingError()) ;
      }

    },);
  }

}
