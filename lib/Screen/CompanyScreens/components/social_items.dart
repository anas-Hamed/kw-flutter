import 'package:explorer_app/Components/social_item.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:easy_localization/easy_localization.dart' as L;

// ignore: must_be_immutable
class SocialItems extends StatelessWidget {
  bool hasSocial = false;

  SocialItems({
    Key? key,
    required this.company,
  }) : super(key: key) {
    hasSocial = company.website != null ||
        company.instagram != null ||
        company.twitter != null ||
        company.facebook != null ||
        company.snapchat != null ||
        company.linkedin != null;
  }

  final Company company;

  @override
  Widget build(BuildContext context) {
    return hasSocial
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 8,
              ),
              Text(
                "social".tr(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(children: [
                      SocialItem(
                          icon: SvgPicture.asset('assets/icons/website.svg',
                              height: 25, color: Colors.white),
                          value: company.website),
                      SocialItem(
                          icon: SvgPicture.asset('assets/icons/instagram.svg',
                              height: 25, color: Colors.white),
                          value: company.instagram),
                      SocialItem(
                          icon: SvgPicture.asset('assets/icons/twitter.svg',
                              height: 25, color: Colors.white),
                          value: company.twitter),
                      SocialItem(
                          icon: SvgPicture.asset('assets/icons/facebook.svg',
                              height: 25, color: Colors.white),
                          value: company.facebook),
                      SocialItem(
                          icon: SvgPicture.asset('assets/icons/snapchat.svg',
                              height: 25, color: Colors.white),
                          value: company.snapchat),
                      SocialItem(
                          icon: SvgPicture.asset('assets/icons/linkedin.svg',
                              height: 25, color: Colors.white),
                          value: company.linkedin),
                    ]),
                  )),
            ],
          )
        : Center();
  }
}
