import 'package:cached_network_image/cached_network_image.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/CategoryScreens/category_show_screen.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_index_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:explorer_app/Models/Category.dart';

class HCategoryCard extends StatelessWidget {
  final Category _category;
  const HCategoryCard(this._category,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(_category.parentId != null){
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => CompanyIndexScreen(categoryId:_category.id)));
        }
        else{
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => CategoryShowScreen(category:_category)));
        }
      },
      child: Card(
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  border: Border.all(color: MyColors.accentColor,width: 1,style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Container(
                  height: SizeConfig.width / 4,
                  width: SizeConfig.width / 4,
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                      image: DecorationImage(
                          image: CachedNetworkImageProvider("${_category.image}",cacheManager: BaseHelper.cacheManager),
                          fit: BoxFit.cover,
                          alignment: Alignment.center)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("${_category.name}",style: TextStyle(fontSize: 20),softWrap: false),
              )
            ],
          ),
        ),
      ),
    );
  }
}
