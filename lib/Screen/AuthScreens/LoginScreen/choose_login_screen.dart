import 'package:explorer_app/Components/auth_header.dart';
import 'package:explorer_app/Components/saved_accounts.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/bloc/choose_login_bloc.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';

class ChooseLoginScreen extends StatefulWidget {
  final String? redirect;

  const ChooseLoginScreen({Key? key, this.redirect}) : super(key: key);

  @override
  State<ChooseLoginScreen> createState() => _ChooseLoginScreenState();
}

class _ChooseLoginScreenState extends State<ChooseLoginScreen> {
  late ChooseLoginBloc bloc;
  Color color = MyColors.primaryColor;
  @override
  void initState() {
    bloc = ChooseLoginBloc();
    bloc.add(Load(null));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
                create: (context) => bloc,
                child: BlocBuilder<ChooseLoginBloc,BaseState>(
                  builder: (context, state) {
                    if (state is GoLoginScreen) {
                      color = Colors.white;
                      return LoginScreen(
                        redirect: widget.redirect,
                        email: state.email,
                        password: state.password,
                      );
                    } else if (state is GoSavedAccountsScreen) {
                      color = MyColors.primaryColor;
                      return SavedAccounts(
                        accounts: state.accounts,
                      );
                    }
                    return Center(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: CircularProgressIndicator(),
                    ));
                  },
                ),
              );
  }
}
