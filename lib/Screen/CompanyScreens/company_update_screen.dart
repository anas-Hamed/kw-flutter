import 'package:explorer_app/Components/keyboard_hide.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Models/CompanyRequest.dart';
import 'package:explorer_app/Screen/CompanyScreens/Bloc/company_bloc.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/row_tab.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/tabs/base_info_tab.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/tabs/contacts_tab.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/tabs/images_tab.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/tabs/location_tab.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';

class CompanyUpdateScreen extends StatefulWidget {
  final Company company;

  const CompanyUpdateScreen({Key? key, required this.company})
      : super(key: key);

  @override
  _CompanyUpdateScreenState createState() => _CompanyUpdateScreenState();
}

class _CompanyUpdateScreenState
    extends BlocWidget<CompanyUpdateScreen, CompanyBloc>
    with SingleTickerProviderStateMixin {
  int index = 0;
  String title = '';

  CompanyRequest companyRequest = CompanyRequest();

  @override
  void initState() {
    bloc = CompanyBloc();
    bloc.add(Load(widget.company.id));
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  stateHandler(BuildContext context, state) {
    if (state is LoadingData) {
      LoadingProgress.push(context);
    }
    if (state is Loaded || state is ValidationError || state is LoadingError) {
      LoadingProgress.pop(context);
    }
    if (state is ValidationError) {
      Utils.errorToast(context, 'entries_error'.tr());
    }
    if (state is Loaded) {
      if (state.data == null){
        Navigator.of(context).pop();
      }
      else {
        companyRequest = CompanyRequest.fromCompany(state.data);
      }
    }
  }
  _setIndex(int p1) {
    if (index != p1) {
      setState(() {
        index = p1;
      });
    }
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return KeyBoardHide(
      child: IndexedStack(
        index: index,
        children: [
          BaseInfoTab(
            onNext: _setIndex,
            validation: validation,
            editParentCategory: false,
            companyRequest: companyRequest,
          ),
          ContactsTab(
            onNext: _setIndex,
            validation: validation,
            companyRequest: companyRequest,
          ),
          ImagesTab(
            onNext: _setIndex,
            validation: validation,
            companyRequest: companyRequest,
          ),
          LocationTab(
              companyRequest: companyRequest,
              onNext: (value) {
                LoadingProgress.push(context);
                bloc.add(UpdateCompany(companyRequest));
              },
              validation: validation),
        ],
      ),
    );
  }

  @override
  Widget parentWidget({child}) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: MyColors.bgWhite,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: Text(
          widget.company.arName,
          style: TextStyle(fontWeight: FontWeight.normal),
        ),
        leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context)
                    .pushNamedAndRemoveUntil('/home', (route) => false);
              }
            }),
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  RowTab(
                      index: 0,
                      activeIndex: index,
                      title: 'basic_info'.tr(),
                      hasError: hasErrors('base'),
                      onPressed: _setIndex),
                  RowTab(
                      index: 1,
                      activeIndex: index,
                      title: 'communicating'.tr(),
                      hasError: hasErrors('contacts'),
                      onPressed: _setIndex),
                  RowTab(
                      index: 2,
                      activeIndex: index,
                      title: 'images'.tr(),
                      hasError: hasErrors('images'),
                      onPressed: _setIndex),
                  RowTab(
                      index: 3,
                      activeIndex: index,
                      title: 'location'.tr(),
                      hasError: hasErrors('location'),
                      onPressed: _setIndex),
                ],
              ),
            )),
      ),
      body: child,
    );
  }

  @override
  Widget? errorWidget(bloc, state) => null;

  hasErrors(String s) {
    if (s == 'base') {
      return validation['image'] != null ||
          validation['ar_name'] != null ||
          validation['en_name'] != null ||
          validation['category_id'] != null ||
          validation['tags'] != null ||
          validation['work_times'] != null ||
          validation['about'] != null;
    } else if (s == 'contacts') {
      return validation['phone'] != null ||
          validation['whatsapp'] != null ||
          validation['email'] != null ||
          validation['website'] != null ||
          validation['facebook'] != null ||
          validation['twitter'] != null ||
          validation['snapchat'] != null ||
          validation['linkedin'] != null ||
          validation['instagram'] != null;
    } else if (s == 'location') {
      return validation['location'] != null;
    } else if (s == 'images') {
      int hasMatch = 0;
      validation.forEach((key, value) {
        if (RegExp('images.[0-1000]').hasMatch(key)) {
          hasMatch += 1;
        }
      });
      return validation['images'] != null || hasMatch > 0;
    }
  }
}
