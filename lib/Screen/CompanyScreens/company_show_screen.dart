import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Screen/CompanyScreens/Bloc/company_bloc.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/direct_chat_button.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/location_show.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/name_and_category.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/rate_with_action.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/tags.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/top_sliver.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/work_time_show.dart';
import 'package:explorer_app/Screen/IndexScreen/components/images_slider.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';

import 'components/social_items.dart';
import 'components/contacts.dart';

class CompanyShowScreen extends StatefulWidget {
  final int id;

  const CompanyShowScreen({Key? key, required this.id}) : super(key: key);

  @override
  _CompanyShowScreenState createState() => _CompanyShowScreenState();
}

class _CompanyShowScreenState
    extends BlocWidget<CompanyShowScreen, CompanyBloc> {
  @override
  void initState() {
    bloc = CompanyBloc();
    bloc.add(Load(widget.id));
    super.initState();
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    Company company = state.data;
    return Column(
      children: [
        Expanded(
            child: CustomScrollView(
          shrinkWrap: true,
          slivers: [
            TopSliver(company: company),
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(8.0),
                width: SizeConfig.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NameAndCategory(company: company),
                    RateWithAction(company: company),
                    ImagesSlider(company.images),
                    SizedBox(
                      height: 8,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Contacts(
                              company: company,
                            ),
                            SocialItems(company: company),
                            WorkTimeShow(days: company.workTimes),
                            SizedBox(
                              height: 8,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text('${company.about ?? ''}'),
                            ),
                            TagsRow(company: company),
                            LocationShow(company: company,onFailCallback: (){
                              bloc.add(SendDialogError('حدث خطأ أثناء تشغيل الاتجاهات'));
                            },)
                          ]),
                    )
                  ],
                ),
              ),
            )
          ],
        )),
        DirectChatButton(company: company),
      ],
    );
  }

  @override
  Widget parentWidget({child}) {
    return Scaffold(
      backgroundColor: MyColors.bgWhite,
      body: child,
    );
  }
}
