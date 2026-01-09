import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:easy_localization/easy_localization.dart' as L;
class NameAndCategory extends StatelessWidget {
  final Company company;
  const NameAndCategory({Key? key,required this.company}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                  vertical: 4, horizontal: 8),
              child: Text(
                  "${context.locale.toString() == 'ar' ? company.arName : company.enName}",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            if (company.isTrusted == true)
              SvgPicture.asset(
                'assets/icons/trust.svg',
                height: 22,
              )
          ],
        ),
        Container(
          padding:
          EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(
            "${company.category!.name}",
            style: TextStyle(
              color: MyColors.accentColor,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
          ),
          decoration: BoxDecoration(
            color: MyColors.primaryColor,
          ),
        )
      ],
    );
  }
}
