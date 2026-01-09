import 'package:explorer_app/Helpers/clip_shadow_path.dart';
import 'package:explorer_app/Helpers/curve_cliper.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/choose_login_screen.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
class PageViewerScreen extends StatefulWidget {
  const PageViewerScreen({Key? key}) : super(key: key);

  @override
  _PageViewerScreenState createState() => _PageViewerScreenState();
}

class _PageViewerScreenState extends State<PageViewerScreen> {
  int activeIndex = 0;
  final PageController controller = PageController(initialPage: 0);
  List<Widget> _pages = [
    SinglePageViewer(
      title: Text('page1_title'.tr(),
        style: TextStyle(color: Colors.white,fontSize: 25),textAlign: TextAlign.center,),
      description: Text('page1_subtitle'.tr(),
          style: TextStyle(color: Colors.white,fontSize: 18,wordSpacing: 2),textAlign: TextAlign.center),
      icon: Padding(
        padding: EdgeInsets.only(bottom: 25),
        child: SvgPicture.asset('assets/icons/logo.svg',height: 80 ,color: Colors.white,),
      ),
    ),
    SinglePageViewer(
      title: Text('page2_title'.tr(),style: TextStyle(color: Colors.white,fontSize: 25),),
      description: Text('page2_subtitle'.tr(),style: TextStyle(color: Colors.white,fontSize: 18,wordSpacing: 2),textAlign: TextAlign.center),
      icon: Padding(
        padding: EdgeInsets.only(bottom: 25),
        child: SvgPicture.asset('assets/icons/press-button.svg',height: 80,color: Colors.white,),
      ),
    ),
    SinglePageViewer(
      title: Text('page3_title'.tr(),style: TextStyle(color: Colors.white,fontSize: 25),),
      description: Text('page3_subtitle'.tr(),style: TextStyle(color: Colors.white,fontSize: 18,wordSpacing: 2),textAlign: TextAlign.center),
      icon: Padding(
        padding: EdgeInsets.only(bottom: 25),
        child: SvgPicture.asset('assets/icons/be-different.svg',height: 80,color: Colors.white,),
      ),
    ),
  ];
  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(Utils.primaryStatusBar());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          elevation: 0,
          title: Image.asset(
            'assets/icons/h_logo_white.png',
            fit: BoxFit.contain,
            width: 150,
          ),
          centerTitle: true),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
        color: MyColors.primaryColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
                onPressed: () {
                  BaseHelper.shared!.setBool('page_view', true);
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => ChooseLoginScreen(redirect: '/home',),
                  ));
                },
                child: Text(
                  'skip'.tr(),
                  style: TextStyle(color: Colors.white),
                )),
            TextButton(
                onPressed: () {
                  if(_pages.length == activeIndex + 1){
                    BaseHelper.shared!.setBool('page_view', true);
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) => ChooseLoginScreen(redirect: '/home',),
                    ));
                  }
                  else{
                    controller.animateToPage(activeIndex + 1,curve: Curves.easeIn, duration: Duration(milliseconds: 500));
                  }
                },
                child: Text('next'.tr(), style: TextStyle(color: Colors.white))),
          ],
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            PageView(
              onPageChanged: (index) {
                setState(() {
                  activeIndex = index;
                });
              },
              controller: controller,
              children: _pages,
            ),
            Positioned(
              width: SizeConfig.width,
              bottom: 25,
              left: 0,
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _pages.asMap().map((index,e) => MapEntry(index, Padding(
                    padding: EdgeInsets.all(4),
                    child:Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        border: activeIndex == index ? Border.all(color: MyColors.accentColor) : null,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: activeIndex == index ?  Colors.white : Colors.white.withOpacity(0.5)
                        ),
                      ),
                    ) ,
                  )) ).values.toList(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class SinglePageViewer extends StatelessWidget {
  final Widget icon;
  final Widget title;
  final Widget description;

  const SinglePageViewer({
    Key? key, required this.icon, required this.title, required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: MyColors.primaryColor,
      child: Column(
        children: [
          SizedBox(
            height: SizeConfig.height * 1/2,
            child: ClipShadowPath(
              shadow: Shadow(
                  offset: Offset(1, 1),
                  blurRadius: 15,
                  color: Colors.black.withOpacity(0.3)),
              clipper: CurveClipper(),
              child: ClipPath(
                clipper: CurveClipper(),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: MyColors.primaryColor,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      icon,
                      SizedBox(
                        height: 24,
                      ),
                      title,
                      SizedBox(
                        height: 40,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
              child: Center(
            child: Padding(
              padding: EdgeInsets.all(17),
              child: description,
            ),
          ))
        ],
      ),
    );
  }
}
