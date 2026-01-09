import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/companyCard.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/list_bloc_widget.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:flutter/services.dart';
import 'Bloc/favorite_screen_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  _FavoriteScreenState createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends ListBlocWidget<FavoriteScreen,FavoriteScreenBloc> {
  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(Utils.primaryStatusBar());
    bloc = FavoriteScreenBloc();
    bloc.add(LoadAll(null));
    super.initState();
  }


  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.favorite.tr(),style: TextStyle(fontWeight: FontWeight.normal)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: child,
      ),
    );
  }
  @override
  Widget emptyResult() => Text("${LocaleKeys.no_result.tr()}");
  @override
  Widget allLoadedWidget() => Text("${LocaleKeys.all_loaded.tr()}");

  @override
  Widget itemCard(data) => CompanyCard(data,onUnFav: (company){
    setState(() {
      this.data.remove(company);
      if(this.data.length == 0){
        this.noResults = true;
      }
    });
  });
}