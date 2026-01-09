import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/choose_login_screen.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/login_screen.dart';
import 'package:explorer_app/Screen/CategoryScreens/category_parent_screen.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_create_screen.dart';
import 'package:explorer_app/Screen/FavoriteScreen/favorite_screen.dart';
import 'package:explorer_app/Screen/IndexScreen/index_screen.dart';
import 'package:explorer_app/Screen/ProfileScreen/profile_screen.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:bloc_stuff/Models/Auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:explorer_app/Components/notification_counter.dart';
import 'package:explorer_app/Components/double_click_to_close.dart';
class HomeScreen extends StatefulWidget {
  final int? pageIndex;

  const HomeScreen({Key? key, this.pageIndex}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int pageIndex = 0;
  List<Widget> _children = [];

  @override
  void initState() {
    _children = [
      IndexScreen(
        onShowMore: () {
          setState(() {
            pageIndex = 1;
          });
        },
      ),
      CategoryParentScreen(),
      FavoriteScreen(),
      ProfileScreen(),
    ];
    if (widget.pageIndex != null) {
      setState(() {
        pageIndex = widget.pageIndex!;
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: MyColors.bgWhite,
      body: DoubleClickToClose(
          child: _children[pageIndex]),
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                  icon: SvgPicture.asset('assets/icons/home.svg',
                      color:
                          pageIndex == 0 ? MyColors.primaryColor : Colors.grey),
                  onPressed: () {
                    setState(() {
                      pageIndex = 0;
                    });
                  }),
              IconButton(
                  icon: SvgPicture.asset('assets/icons/categories.svg',
                      color:
                          pageIndex == 1 ? MyColors.primaryColor : Colors.grey),
                  onPressed: () {
                    setState(() {
                      pageIndex = 1;
                    });
                  }),
              SizedBox(width: 16),
              IconButton(
                  icon: SvgPicture.asset('assets/icons/heart.svg',
                      width: 28,
                      color:
                          pageIndex == 2 ? MyColors.primaryColor : Colors.grey),
                  onPressed: () {
                    if (Auth.instance!.loggedIn) {

                      setState(() {
                        pageIndex = 2;
                      });
                    } else {
                      Utils.errorToast(context, 'must_login'.tr());
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => ChooseLoginScreen(
                                redirect: '/favorite',
                              )));
                    }
                  }),
              IconButton(
                  icon: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        SvgPicture.asset('assets/icons/profile.svg',
                            color:
                            pageIndex == 3 ? MyColors.primaryColor : Colors.grey),
                        Positioned(
                          right: -10,
                          top: -10,
                          child: NotificationCounter() ,
                        )
                      ]),
                  onPressed: () {
                    setState(() {
                      pageIndex = 3;
                    });
                  }),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        foregroundColor: Colors.white,
        focusColor: MyColors.accentColor.withOpacity(0.7),
        splashColor: MyColors.accentColor.withOpacity(0.7),
        elevation: 0,
        onPressed: () {
          Utils.mustAuth(
              redirect: '/create-company',
              onPass: (){
                Navigator.of(context).push(BaseHelper.createRoute(
                    CompanyCreateScreen(),
                    offset: Offset(0, 1)));
              });
        },
        tooltip: '',
        child: Icon(Icons.add, size: 35),
      ),
    );
  }

}



