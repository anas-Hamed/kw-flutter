import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/CategoryScreens/components/category_card.dart';
import 'package:explorer_app/Screen/CategoryScreens/components/loading.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/grid_bloc_widget.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:flutter/services.dart';
import '../CategoryScreens/Bloc/category_bloc.dart';
import 'package:easy_localization/easy_localization.dart' as L;
class CategoryParentScreen extends StatefulWidget {
  const CategoryParentScreen({Key? key}) : super(key: key);

  @override
  _CategoryParentScreenState createState() => _CategoryParentScreenState();
}

class _CategoryParentScreenState extends GridBlocWidget<CategoryParentScreen,CategoryBloc> {
  @override
  void initState() {

    SystemChrome.setSystemUIOverlayStyle(Utils.primaryStatusBar());
    bloc = CategoryBloc();
    bloc.add(LoadAll(null));
    hasLoadMore = false;
    super.initState();

  }
  @override
  Widget itemCard(data) => CategoryCard(data);
  double childAspectRatio() => .85;
  int crossAxisCount() => 3;

  @override
  Widget? loadingWidget() => ShimmerLoading(hasHeader: false,);
  @override
  Widget allLoadedWidget() => Center();

  @override
  Widget emptyResult() => Container(
    padding: EdgeInsets.all(8),
    child: Center(
      child: Text('no_result'.tr()),
    ),
  );


  @override
  Widget parentWidget({child}) {
    return Scaffold(
      appBar: AppBar(
        leading: Center(),
        elevation: 0,
        backgroundColor: MyColors.primaryColor,
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Image.asset('assets/icons/h_logo_white.png',width: 160,),
        ),
        centerTitle: true,
      ),
      body:SafeArea(
        child: child,
      ),
    );
  }

  @override
  topBar() {
    return SizedBox(height: 32,);
  }
}