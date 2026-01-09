import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Category.dart';
import 'package:explorer_app/Screen/CategoryScreens/components/category_card.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:easy_localization/easy_localization.dart';

class CategoriesGrid extends StatelessWidget {
  final List<Category> _categories;
  final Function? onShowMore;

  const CategoriesGrid(this._categories, {Key? key, this.onShowMore})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: .85,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        if (index < 5) return CategoryCard(_categories[index]);
        return InkWell(
          onTap: () {
            onShowMore!();
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                    child: Icon(Icons.add,
                        size: SizeConfig.width / 5,
                        color: MyColors.accentColor),
                    height: SizeConfig.width / 4.5,
                    width: SizeConfig.width / 4.5,
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: MyColors.accentColor,
                            width: 1,
                            style: BorderStyle.solid),
                        borderRadius: BorderRadius.circular(100))),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(LocaleKeys.show_all.tr()),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
