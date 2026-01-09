import 'dart:async';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';

class ProfileBloc extends BaseBloc<BaseEvent, BaseState> {
  ProfileBloc() : super(LoadingData());

  @override
  Stream<BaseState> childMapEventToState(
    event,
  ) async* {
    // TODO: implement mapEventToState
  }
}
