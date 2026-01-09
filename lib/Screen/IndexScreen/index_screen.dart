import 'package:explorer_app/Components/keyboard_hide.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/Ad.dart';
import 'package:explorer_app/Models/Category.dart';
import 'package:explorer_app/Screen/IndexScreen/components/search_field.dart';
import 'package:explorer_app/Screen/SearchScreen/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:bloc_stuff/GlobalComponents/error_reload_widget.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:flutter/services.dart';
import 'Bloc/index_screen_bloc.dart';
import 'components/ads_slider.dart';
import 'components/categories_grid.dart';
import 'components/loading.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';

import 'package:easy_localization/easy_localization.dart';

class IndexScreen extends StatefulWidget {
  final Function? onShowMore;

  const IndexScreen({Key? key, this.onShowMore}) : super(key: key);

  @override
  _IndexScreenState createState() => _IndexScreenState();
}

class _IndexScreenState extends BlocWidget<IndexScreen, IndexScreenBloc> {
  List<Category> _categories = [];
  List<Ad> _ads = [];

  @override
  void initState() {
    bloc = IndexScreenBloc();
    bloc.add(Load(null));
    super.initState();
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    SystemChrome.setSystemUIOverlayStyle(Utils.primaryStatusBar());
    _categories = state.data['categories']
        .map((el) => Category.fromJson(el))
        .cast<Category>()
        .toList();
    _ads = state.data['ads'].map((el) => Ad.fromJson(el)).cast<Ad>().toList();
    return KeyBoardHide(child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          AdsSlider(_ads),
          SizedBox(height: 35),
          Image.asset('assets/icons/h_logo.png',
              width: SizeConfig.width * .66),
          SizedBox(height: 8),
          SearchField(
            hint: LocaleKeys.search_category_company.tr(),
            onSearch: (value) {
              if (value.length >= 3) {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => SearchScreen(value),
                ));
              } else {
                Utils.sendToast(context, 'type_3_letters'.tr(),textColor: Colors.white);
              }
            },
          ),
          SizedBox(height: 35),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CategoriesGrid(
              _categories,
              onShowMore: () => widget.onShowMore!(),
            ),
            ),
          ),
        ],
      ),
    ),);
  }

  @override
  Widget? loadingWidget() => ShimmerLoading();

  Widget? errorWidget(bloc, state) => ErrorReloadWidget(
      error: '', title: 'try_again'.tr(), onTap: () => bloc.add(Load(null)));
}


