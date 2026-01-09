import 'package:explorer_app/Components/h_category_card.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/companyCard.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/list_bloc_widget.dart';
import 'Bloc/search_bloc.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
class SearchScreen extends StatefulWidget {
  final String keyword;

  const SearchScreen(this.keyword,{Key? key}) : super(key: key);

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState
    extends ListBlocWidget<SearchScreen, SearchBloc> {
  @override
  void initState() {
    bloc = SearchBloc();
    bloc.add(LoadAll(widget.keyword));
    super.initState();
  }
  @override
  BaseEvent loadMoreEvent() => LoadAll(widget.keyword);




  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.search_category_company.tr(),style: TextStyle(fontWeight: FontWeight.normal)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: child,
      ),
    );
  }

  @override
  Widget itemCard(data) => (data is Company) ? CompanyCard(data) : HCategoryCard(data);

  @override
  Widget emptyResult() => Text("${'no_result'.tr()}");

  @override
  Widget allLoadedWidget() => Text("${LocaleKeys.all_loaded.tr()}");
}
