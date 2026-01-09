import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Setting.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:explorer_app/Components/social_item.dart';
class AboutUs extends StatelessWidget {
  const AboutUs({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.bgWhite,
      appBar: AppBar(
        centerTitle: true,
        title: Text(LocaleKeys.about_us.tr(),style: TextStyle(fontWeight: FontWeight.normal),),
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios), onPressed: (){
          Navigator.of(context).pop();
        }),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:16.0),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Image.asset('assets/icons/logo.png',width: 125),
                  ),
                ),
                Text('Kuwait Explorer',style: TextStyle(fontSize: 30),),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('developed_by'.tr() ),
                    TextButton(
                      child: Text('telecode'.tr()),
                      onPressed: () async {
                        await launch('https://telecode.tech');
                      },
                    )
                  ],
                ),
                Html(
                  data: Setting.instance()?.aboutUs,
                ),
                Divider(),
                SizedBox(height: 16,),
                Text(
                  "contacts_info".tr(),
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 16,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SocialItem(value: "mailto:${Setting.instance()!.email}", icon: Icon(Icons.email,color: Colors.white,size: 25,)),
                        SocialItem(value: "tel:${Setting.instance()!.phone}", icon: Icon(Icons.phone,color: Colors.white,size: 25,)),
                        SocialItem(
                            icon: SvgPicture.asset(
                                'assets/icons/whatsapp.svg',
                                height: 25,
                                color: Colors.white),
                            value: "https://wa.me/${Setting.instance()!.whatsapp}"),
                        SocialItem(
                            icon: SvgPicture.asset(
                                'assets/icons/website.svg',
                                height: 25,
                                color: Colors.white),
                            value: Setting.instance()!.website),
                        SocialItem(
                            icon: SvgPicture.asset(
                                'assets/icons/instagram.svg',
                                height: 25,
                                color: Colors.white),
                            value: Setting.instance()!.instagram),
                        SocialItem(
                            icon: SvgPicture.asset(
                                'assets/icons/linkedin.svg',
                                height: 25,
                                color: Colors.white),
                            value: Setting.instance()!.linkedin),
                        SocialItem(
                            icon: SvgPicture.asset(
                                'assets/icons/snapchat.svg',
                                height: 25,
                                color: Colors.white),
                            value: Setting.instance()!.snapchat),
                        ],
                    ),
                  ),
                ),

                SizedBox(height: 16,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
