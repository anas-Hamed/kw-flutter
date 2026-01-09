import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
class SocialItem extends StatelessWidget {
  final String? value;
  final Widget icon;

  const SocialItem({Key? key, required this.value, required this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return value != null
        ? Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: InkWell(
        onTap: () async {
          String _url = '$value';
          return await canLaunch(_url)
              ? await launch(_url)
              : Utils.errorToast(context, '');
        },
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: MyColors.primaryColor),
          child: Center(
            child: icon,
          ),
        ),
      ),
    )
        : Center();
  }
}