import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_create_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'components/companies_drop_down.dart';
import 'Bloc/trust_company_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';

class TrustCompanyScreen extends StatefulWidget {
  const TrustCompanyScreen({Key? key}) : super(key: key);

  @override
  _TrustCompanyScreenState createState() => _TrustCompanyScreenState();
}

class _TrustCompanyScreenState
    extends BlocWidget<TrustCompanyScreen, TrustCompanyBloc> {
  int? companyId;
  String? error;
  List<Company> companies = [];

  @override
  void initState() {
    bloc = TrustCompanyBloc();
    bloc.add(Load(null));
    super.initState();
  }

  @override
  stateHandler(BuildContext context, state) {
    LoadingProgress.pop(context);
    if (state is CompanyLoaded) {
      companies = state.data;
    }
    else if(state is Loaded){
      Navigator.of(context).pop();
      Utils.successToast(context, 'تم ارسال الطلب ');
    }
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return (companies.length == 0)
        ? Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'no_companies_to_trust'.tr(),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  MyButton(
                      onPress: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => CompanyCreateScreen(),));
                      },
                      label: "create_company".tr())
                ],
              ),
            ),
          )
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CompanyDropDown(
                    label: 'company'.tr(),
                    color: MyColors.bgGreyAccent,
                    hint: 'choose_company'.tr(),
                    value: companyId,
                    items: companies,
                    error: error,
                    onChanged: (value) {
                      setState(() {
                        companyId = value as int;
                      });
                    }),
                SizedBox(
                  height: 16,
                ),
                MyButton(
                    onPress: () {
                      setState(() {
                        error = null;
                      });
                      if (companyId != null) {
                        LoadingProgress.push(context);
                        bloc.add(TrustCompany(companyId!));
                      } else {
                        setState(() {
                          error = 'choose_company'.tr();
                        });
                      }
                    },
                    label: 'accept'.tr())
              ],
            ),
          );
  }

  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        title: Text('trust_company_request'.tr(),
            style: TextStyle(fontWeight: FontWeight.normal)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: child,
      ),
    );
  }
}
