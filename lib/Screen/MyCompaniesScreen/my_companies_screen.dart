import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_create_screen.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/companyCard.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/list_bloc_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'Bloc/my_companies_screen_bloc.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/error_reload_widget.dart';


class MyCompaniesScreen extends StatefulWidget {
  const MyCompaniesScreen({Key? key}) : super(key: key);

  @override
  _MyCompaniesScreenState createState() => _MyCompaniesScreenState();
}

class _MyCompaniesScreenState extends ListBlocWidget<MyCompaniesScreen,MyCompaniesScreenBloc> {
  @override
  void initState() {
    bloc = MyCompaniesScreenBloc();
    hasLoadMore = false;
    bloc.add(LoadAll(null));
    super.initState();
  }


  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.my_companies.tr(),style: TextStyle(fontWeight: FontWeight.normal)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: child,
      ),
    );
  }


  @override
  Widget emptyResult() => Center(
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'no_result'.tr(),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 16,
          ),
          MyButton(
              onPress: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CompanyCreateScreen(),)).then((value) {
                  setState(() {
                    data = [];
                  });
                  bloc.offset = 0;
                  bloc.add(LoadAll(null));
                });
              },
              label: "create_company".tr())
        ],
      ),
    ),
  );
  @override
  Widget? errorWidget(bloc, state) => ErrorReloadWidget(
      error: '', title: 'try_again'.tr(), onTap: () => bloc.add(LoadAll(null)));

  @override
  Widget allLoadedWidget() => Text("${LocaleKeys.all_loaded.tr()}");
  Widget itemCard(data) => CompanyCard(data,showControl: true,onDelete: (company){
    setState(() {
      this.data.remove(company);
      if(this.data.length == 0){
        this.noResults = true;
      }
    });
  },
  afterUpdate: (company){
    this.data = [];
    bloc.add(LoadAll(null));
  },);

  @override
  Widget topBar() {
    if(data.cast<Company>().where((element) => !element.isActive! || !element.hasPaid!).toList().length >  0){
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          elevation: 0,
          color: Colors.redAccent.withOpacity(0.3),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('disabled_companies_message'.tr(),style: TextStyle(color: Colors.redAccent),),
          ),
        ),
      );
    }
    return Center();
  }



}