import 'package:explorer_app/Components/rate_widget.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:rating_dialog/rating_dialog.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:bloc_stuff/ApiControllers/api_controller.dart';


class RateWithAction extends StatefulWidget {
  final Company company;
  const RateWithAction({Key? key, required this.company}) : super(key: key);

  @override
  _RateWithActionState createState() => _RateWithActionState();
}

class _RateWithActionState extends State<RateWithAction> {
  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        RateWidget(widget.company.averageRate),
        TextButton(
          onPressed: () {
            showDialog(
                context: context,
                builder: (context) => RatingDialog(
                  title: Text('rate_company'.tr()),
                  message: Text(''),
                  commentHint: '',
                  submitButtonText: 'rate'.tr(),
                  onSubmitted: _rate,
                ));
          },
          child: Text('rate'.tr()),
        )
      ],
    );
  }

  _rate(rate) async {
    if (!Utils.checkAuth()) {
      Utils.errorToast(this.context, "must_login".tr());
    } else {
      try {
        var res = await ApiController.post('company/rate',
            query: {"company_id": widget.company.id, "rate": rate.rating});
        setState(() {
          widget.company.averageRate = res['data'];
        });
        Utils.successToast(this.context, "thanks_for_rating".tr());
      } catch (e) {
        Utils.errorToast(this.context, "rating_error".tr());
      }
    }
  }
}
