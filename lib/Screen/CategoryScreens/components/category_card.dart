import 'package:cached_network_image/cached_network_image.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Screen/CategoryScreens/category_show_screen.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_index_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:explorer_app/Models/Category.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
class CategoryCard extends StatelessWidget {
  final Category _category;
  const CategoryCard(this._category,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(_category.parentId != null){
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => CompanyIndexScreen(categoryId:_category.id,title: _category.name,)));
        }
        else{
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => CategoryShowScreen(category:_category)));
        }
      },
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              border: Border.all(color: MyColors.accentColor,width: 1,style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Container(
              height: SizeConfig.width / 4.5,
              width: SizeConfig.width / 4.5,

              clipBehavior: Clip.hardEdge,
              child: CachedNetworkImage(imageUrl: "${_category.image}",
                  cacheManager: CacheManager(Config(
                      'category',stalePeriod: Duration(days: 30)
                  )),
                  fit: BoxFit.cover,
                  placeholder: (_,__) => Image.asset('assets/icons/logo.png'),
                  alignment: Alignment.center
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100)),
            ),
          ),
          SizedBox(height: 8),
          Text("${_category.name}",style: TextStyle(fontSize: SizeConfig.widthRate(28)),textAlign: TextAlign.center,overflow: TextOverflow.ellipsis,maxLines: 2,)

        ],
      ),
    );
  }
}
