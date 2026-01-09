import 'dart:convert';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';


class DeleteAccount extends BaseEvent{
  final Map account;
  DeleteAccount(this.account);
}
class AccountDeleted extends BaseState{
  final List<Map> accounts;
  AccountDeleted(this.accounts);
}
class SavedAccountsBloc extends BaseBloc<BaseEvent, BaseState> {
  SavedAccountsBloc() : super(LoadingData());

  @override
  Stream<BaseState> childMapEventToState(event) async* {
    if (event is Load) yield* loadData(event);
    if (event is DeleteAccount) yield* deleteAccount(event);
  }

  Stream<BaseState> loadData(event) async* {
    yield LoadingData();
    List<String>? oldAccounts = BaseHelper.shared!.getStringList('accounts');
    if (oldAccounts != null) {
      yield Loaded(oldAccounts.map((e) => jsonDecode(e)).toList());
    } else {
      yield Loaded([]);
    }
  }
  Stream<BaseState> deleteAccount(event) async* {
    List<String>? oldAccounts = BaseHelper.shared!.getStringList('accounts');
    if (oldAccounts != null) {
      List<Map<String,dynamic>> accountsList = oldAccounts.map((e) => jsonDecode(e)).cast<Map<String,dynamic>>().toList();
      accountsList.removeWhere((e) => e['email'] == event.account['email']);
      BaseHelper.shared!.setStringList('accounts', accountsList.map((e) => jsonEncode(e)).cast<String>().toList());
      yield Loaded(accountsList);
    } else {
      yield Loaded([]);
    }
  }
}
