import 'package:bloc_stuff/BaseBloc/base_bloc.dart';

class ImagesTabBloc extends BaseBloc<BaseEvent, BaseState> {
  ImagesTabBloc() : super(LoadingData());

  @override
  Stream<BaseState> childMapEventToState(event)   async*{
       if(event is Load) yield* loadData();
  }

  Stream<BaseState> loadData() async* {
    yield LoadingData();
  }

}