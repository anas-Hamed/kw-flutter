import 'package:bloc_stuff/BaseBloc/base_bloc.dart';

class LocationTabBloc extends BaseBloc<BaseEvent, BaseState> {
  LocationTabBloc() : super(LoadingData());

  @override
  Stream<BaseState> childMapEventToState(event)   async*{
       if(event is Load) yield* loadData();
  }

  Stream<BaseState> loadData() async* {
    yield LoadingData();
  }

}