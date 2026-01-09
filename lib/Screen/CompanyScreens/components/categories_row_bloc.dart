import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';

import '../../../Models/Category.dart';

class CategoriesRowBloc extends BaseBloc<BaseEvent, BaseState> {
  List<Category> categories = [];
  CategoriesRowBloc() : super(LoadingData());

  @override
  Stream<BaseState> childMapEventToState(event)   async*{
       if(event is Load) yield* loadData();
  }

  Stream<BaseState> loadData() async* {
    yield LoadingData();
    try {
      var res = await ApiController.get('category?all=true');
      if (res['success']) {
        categories = res['data']
            .map((el) => Category.fromJson(el))
            .cast<Category>()
            .toList();
        yield Loaded(categories);
      } else {
        yield LoadingError();
      }
    } catch (e) {
      yield LoadingError();
    }

  }

}