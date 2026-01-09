import 'package:explorer_app/Components/my_drop_down.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Category.dart';
import 'package:explorer_app/Models/CompanyRequest.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'categories_row_bloc.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:shimmer/shimmer.dart';
class CategoriesRow extends StatefulWidget {
  final Map validation;
  final CompanyRequest companyRequest;
  final bool edit;
  const CategoriesRow({Key? key, required this.validation, required this.companyRequest, this.edit = true}) : super(key: key);

  @override
  _CategoriesRowState createState() => _CategoriesRowState();
}

class _CategoriesRowState extends BlocWidget<CategoriesRow, CategoriesRowBloc> {
  Category? activeCategory;
  List<Category> categories = [];
  List<Category> mainCategories = [];
  List<Category> subCategories = [];
  int? mainCategoryId;
  int? categoryId;

  @override
  void initState() {
    bloc = CategoriesRowBloc();
    bloc.add(Load({}));
    super.initState();
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    categories = state.data;
    mainCategories = categories.where((element) => element.parentId == null).toList();
    if(widget.companyRequest.categoryId != null){
      var category = categories.firstWhere((element) => element.id == widget.companyRequest.categoryId);
      mainCategoryId = categories.firstWhere((element) => element.id == category.parentId).id;
      subCategories = categories.where((element) => element.parentId == mainCategoryId ).toList();
      categoryId = widget.companyRequest.categoryId;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyDropDown(
            required: true,
            label: 'main_category'.tr(),
            color: MyColors.bgGreyAccent,
            hint: 'choose_category'.tr(),
            value: mainCategoryId,
            items: mainCategories,
            onChanged:widget.edit ?  (value) {
              setState(() {
                mainCategoryId = value as int;
                categoryId = null;
                widget.companyRequest.categoryId = null;
                subCategories = categories
                    .where((element) => element.parentId == value)
                    .toList();
              });
            }: null),
        SizedBox(width: 8),
        MyDropDown(
            required: true,
            label: 'branch_category'.tr(),
            color: MyColors.bgGreyAccent,
            hint: 'choose_category'.tr(),
            value: categoryId,
            items: subCategories,
            error: widget.validation['category_id'],
            onChanged: (value) {
              print(value);
              setState(() {
                categoryId = value as int;
                widget.companyRequest.categoryId = categoryId;
              });
            }),
      ],
    );
  }


  @override
  Widget parentWidget({child})  => child;

  @override
  Widget? loadingWidget() => Padding(
    padding: const EdgeInsets.all(8.0),
    child: Shimmer.fromColors(child: Container(
      height: 70,
      color: Colors.black,
    ), baseColor: Colors.grey.withOpacity(0.5), highlightColor: Colors.grey.withOpacity(.2)),
  );


}
