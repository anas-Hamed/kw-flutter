import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/companyCard.dart';
import 'package:explorer_app/Screen/IndexScreen/components/search_field.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/list_bloc_widget.dart';
import 'Bloc/company_bloc.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:bloc_stuff/GlobalComponents/error_reload_widget.dart';
class CompanyIndexScreen extends StatefulWidget {
  final int? categoryId;
  final String? title;

  const CompanyIndexScreen({Key? key, this.categoryId,this.title}) : super(key: key);

  @override
  _CompanyIndexScreenState createState() => _CompanyIndexScreenState();
}

class _CompanyIndexScreenState
    extends ListBlocWidget<CompanyIndexScreen, CompanyBloc> {
  String? search;
  @override
  void initState() {
    bloc = CompanyBloc();
    bloc.add(LoadAll(queryData()));
    super.initState();
  }



  @override
  Widget itemCard(data) => CompanyCard(data);
  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: MyColors.primaryColor,
        title: Text('${widget.title ?? 'companies'.tr()}',style: TextStyle(fontSize: 16),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            color: MyColors.primaryColor,
            child: SearchField(
              hint: 'search_about_company'.tr(),
              onSearch: (value){
                setState(() {
                  data = [];
                  search = value;
                });
                bloc.add(LoadAll(queryData()));
              },
            ),
          ),
          Expanded(
            child: SafeArea(
              child: child,
            ),
          ),
        ],
      ),
    );
  }

  queryData() {
    return {
      "category_id" : widget.categoryId,
      "keyword" : search
    };
  }
  @override
  Widget allLoadedWidget() => Container(
    padding: EdgeInsets.all(8),
    child: Center(
      child: Text('all_loaded'.tr()),
    ),
  );
  @override
  Widget emptyResult() => Container(
    padding: EdgeInsets.all(8),
    child: Center(
      child: Text('no_result'.tr()),
    ),
  );
  Widget? errorWidget(bloc, state) => ErrorReloadWidget(
      error: '', title: 'try_again'.tr(), onTap: () => bloc.add(LoadAll(queryData())));
}
