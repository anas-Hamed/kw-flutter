import 'dart:async';

import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:explorer_app/Models/Category.dart';
import 'package:explorer_app/Models/Company.dart';

class SearchBloc extends BaseBloc<BaseEvent, BaseState> {
  int offset = 0;
  int limit = 12;
  SearchBloc() : super(LoadingData()) {
    on<LoadAll>((event, emit) async {
      try {
        var res = await ApiController.get('search', query: {'search_term': event.data, 'limit': limit, 'offset': offset});
        if (res['success']) {
          List<dynamic> result = res['data'].map((e) {
            return e['type'] == 'company' ? Company.fromJson(e) : Category.fromJson(e);
          }).toList();
          emit(Loaded(result));
          offset += limit;
        } else {
          emit(Loaded([]));
        }
      } catch (e) {
        emit(Loaded([]));
      }
    });
  }


}
