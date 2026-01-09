import 'dart:convert';

import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';

class GoLoginScreen extends BaseState {
  final String? email;
  final String? password;

  GoLoginScreen({this.email, this.password});
}

class GoSavedAccountsScreen extends BaseState {
  final List<dynamic> accounts;

  GoSavedAccountsScreen(this.accounts);
}

class ShowLoginScreen extends BaseEvent {
  final String? email;
  final String? password;

  ShowLoginScreen({this.email, this.password});
}
class DeleteAccount extends BaseEvent{
  final Map account;
  DeleteAccount(this.account);
}
class ShowSavedAccountsScreen extends BaseEvent {}

class ChooseLoginBloc extends BaseBloc<BaseEvent, BaseState> {
  List<String>? oldAccounts;
  static List<dynamic> accounts = [];
  ChooseLoginBloc() : super(LoadingData()){
    oldAccounts = BaseHelper.shared!.getStringList('accounts');
    if(oldAccounts != null){
      accounts = oldAccounts!.map((e) => jsonDecode(e)).toList();
    }
    on<Load>((event, emit) {
      emit(LoadingData()) ;
      if (oldAccounts != null) {
        emit(GoSavedAccountsScreen(accounts)) ;
      } else {
        emit(GoLoginScreen()) ;
      }
    },);
    on<ShowLoginScreen>((event, emit) {
      emit(GoLoginScreen(email: event.email,password: event.password));
    });
    on<ShowSavedAccountsScreen>((event, emit) {
      emit(GoSavedAccountsScreen(accounts));
    });
    on<DeleteAccount>((event, emit) {
      accounts.removeWhere((e) => e['email'] == event.account['email']);
      BaseHelper.shared!.setStringList('accounts', accounts.map((e) => jsonEncode(e)).cast<String>().toList());
      emit(GoSavedAccountsScreen(accounts));
    });
  }




}
