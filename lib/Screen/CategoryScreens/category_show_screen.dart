import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Category.dart';
import 'package:explorer_app/Screen/CategoryScreens/components/category_card.dart';
import 'package:explorer_app/Screen/CategoryScreens/components/loading.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/grid_bloc_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'Bloc/category_bloc.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:easy_localization/easy_localization.dart' as L;
class CategoryShowScreen extends StatefulWidget {
  final Category category;

  const CategoryShowScreen({Key? key, required this.category}) : super(key: key);

  @override
  _CategoryShowScreenState createState() => _CategoryShowScreenState();
}

class _CategoryShowScreenState extends GridBlocWidget<CategoryShowScreen, CategoryBloc> {
  @override
  void initState() {
    bloc = CategoryBloc();
    bloc.add(Load(widget.category.id));
    hasLoadMore = false;
    super.initState();
  }

  @override
  topBar() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
            child: Container(
              height: SizeConfig.width / 3,
              width: SizeConfig.width ,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: CachedNetworkImageProvider("${widget.category.image}",cacheManager: BaseHelper.cacheManager),
                      fit: BoxFit.cover,
                      alignment: Alignment.center)),
            ),
          ),
          Positioned(
              child: Container(
                color: MyColors.primaryColor.withOpacity(.7),

                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text("${widget.category.name}",style: TextStyle(fontSize: 28,color: Colors.white),softWrap: false),
                  ),
                ),
              ))
          ],
        ),
        SizedBox(height: 16,)
      ],
    );
  }

  @override
  Widget itemCard(data) => CategoryCard(data);

  double childAspectRatio() => .85;

  int crossAxisCount() => 3;

  @override
  Widget? loadingWidget() => ShimmerLoading();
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
        elevation: 0,
        centerTitle: true,
        backgroundColor: MyColors.primaryColor,
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Image.asset(
            'assets/icons/h_logo_white.png',
            width: 160,
          ),
        ),
      ),
      body: child,
    );
  }
}
