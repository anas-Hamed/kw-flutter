import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import '../Helpers/curve_cliper.dart';
import '../Helpers/my_colors.dart';
class AuthHeader extends StatelessWidget {

  const AuthHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipPath(
          clipper: CurveClipper(),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: MyColors.primaryColor,
            ),
            child: Column(
              children: [
                SvgPicture.asset('assets/icons/logo.svg'),
                SizedBox(
                  height: 16,
                ),
                Text(
                  'Kuwait Explorer',
                  style: TextStyle(
                      fontSize: 34, color: Colors.white),
                ),
                SizedBox(
                  height: 24,
                ),
                Text(
                  'welcome_with_us'.tr(),
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 8,
        )
      ],
    );
  }
}
