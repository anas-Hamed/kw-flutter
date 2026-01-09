import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/Exceptions/account_disabled_exception.dart';

class CompanyFavoriteButton extends StatefulWidget {
  final Company company;

  const CompanyFavoriteButton({Key? key, required this.company})
      : super(key: key);

  @override
  _CompanyFavoriteButtonState createState() => _CompanyFavoriteButtonState();
}

class _CompanyFavoriteButtonState extends State<CompanyFavoriteButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(4),
      child: Container(
        width: 50,
        height: 50,
        // decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(500),
        //     color: Colors.white.withOpacity(.8)),
        child: IconButton(
            icon: Icon(widget.company.hasFavorite
                ? Icons.favorite
                : Icons.favorite_border),
            color: widget.company.hasFavorite
                ? Colors.redAccent
                : MyColors.bgWhite,
            onPressed: _favorite),
      ),
    );
  }

  _favorite() async {
    if (!Utils.checkAuth()) {
      Utils.errorToast(context, "must_login".tr());
    } else {
      try {
        var res = await ApiController.post(
            'company/${widget.company.id}/toggle-favorite');
        setState(() {
          widget.company.hasFavorite = res['data'];
        });
      } catch (e) {
        if (e is AccountDisabledException) {
          Utils.errorToast(context, 'disabled_account_message'.tr());
        } else {
          Utils.errorToast(context, 'unexpected_error'.tr());
        }
      }
    }
  }
}
