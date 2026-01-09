import 'package:explorer_app/Components/auth_header.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/bloc/choose_login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:flutter_bloc/flutter_bloc.dart';

class SavedAccounts extends StatefulWidget {
  final List<dynamic> accounts;

  const SavedAccounts({Key? key, required this.accounts}) : super(key: key);

  @override
  State<SavedAccounts> createState() => _SavedAccountsState();
}

class _SavedAccountsState extends State<SavedAccounts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: MyColors.primaryColor,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'login'.tr(),
            style: TextStyle(
                color: MyColors.bgWhite, fontWeight: FontWeight.normal),
          ),
          backgroundColor: MyColors.primaryColor,
          elevation: 0,
        ),
        body: SingleChildScrollView(
            child: Column(children: [
          AuthHeader(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 400,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "press_on_account_to_login".tr(),
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                        TextButton(
                            onPressed: () {
                              BlocProvider.of<ChooseLoginBloc>(context).add(ShowLoginScreen());
                            },
                            child: Text('use_other_account'.tr(),
                                style: TextStyle(
                                    color: MyColors.accentColor, fontSize: 12)))
                      ],
                    ),
                    Divider(
                      color: Colors.white,
                    ),
                    Expanded(
                        child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: widget.accounts.length > 0
                          ? Column(
                              children: [
                                ...widget.accounts
                                    .map((e) => AccountCard(account: e))
                                    .toList()
                              ],
                            )
                          : Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text('no_account_saved'.tr(),style: TextStyle(color: Colors.white),),
                              ),
                            ),
                    )),
                  ],
                ),
              ),
            ),
          )
        ])));
    ;
  }
}

class AccountCard extends StatelessWidget {
  final Map account;

  const AccountCard({Key? key, required this.account}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        BlocProvider.of<ChooseLoginBloc>(context).add(ShowLoginScreen(
            email: account['email'], password: account['password']));
      },
      child: SizedBox(
        width: double.infinity,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${account['name']}"),
                        Text(
                          "${account['email']}",
                          style: TextStyle(
                              fontSize: 11, color: MyColors.bgGreyBase),
                        ),
                      ],
                    ),
                    IconButton(
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (_) {
                                return AlertDialog(
                                  title: Text('delete_confirmation'.tr()),
                                  actions: [
                                    TextButton(
                                        onPressed: () {
                                          BlocProvider.of<ChooseLoginBloc>(
                                                  context)
                                              .add(DeleteAccount(account));
                                          Navigator.of(context).pop();
                                        },
                                        child: Text('accept'.tr()))
                                  ],
                                );
                              });
                        },
                        icon: Icon(
                          Icons.delete,
                          color: Colors.red,
                        ))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
