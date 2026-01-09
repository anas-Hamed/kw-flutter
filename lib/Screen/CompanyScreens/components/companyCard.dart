import 'package:explorer_app/Components/rate_widget.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_show_screen.dart';
import 'package:explorer_app/Screen/CompanyScreens/company_update_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:bloc_stuff/Exceptions/account_disabled_exception.dart';
import 'package:bloc_stuff/GlobalComponents/loadingProgress.dart';
class CompanyCard extends StatefulWidget {
  final Company company;
  final Function(dynamic)? onUnFav;
  final Function(dynamic)? onDelete;
  final Function(dynamic)? afterUpdate;
  final bool showControl;

  const CompanyCard(this.company,
      {Key? key, this.onUnFav, this.showControl = false, this.onDelete, this.afterUpdate})
      : super(key: key);

  @override
  _CompanyCardState createState() => _CompanyCardState();
}

class _CompanyCardState extends State<CompanyCard> {
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.company.isActive! || !widget.company.hasPaid!,
      child: Opacity(
        opacity:
            (widget.company.isActive! && widget.company.hasPaid!) ? 1 : 0.5,
        child: Card(
          clipBehavior: Clip.hardEdge,
          elevation: 0,
          child: InkWell(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => CompanyShowScreen(id: widget.company.id),
              )).then((value){
                if(value != null){
                  setState(() {
                    widget.company.hasFavorite = value.hasFavorite ?? false;
                  });
                }
              });
            },
            child: Row(
              children: [
                SizedBox(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      FadeInImage.assetNetwork(
                          placeholder: 'assets/icons/logo.png',
                          image: widget.company.image,
                          width: SizeConfig.widthRate(3)),
                      Positioned(
                          child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Text(
                          "${widget.company.category?.name ?? "-"}",
                          style: TextStyle(
                              color: MyColors.accentColor, fontSize: 10),
                        ),
                        decoration: BoxDecoration(
                          color: MyColors.primaryColor,
                        ),
                      )),
                    ],
                  ),
                ),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          child: Text("${context.locale.toString() == 'ar' ? widget.company.arName : widget.company.enName}",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold),
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1),
                        ),
                        if(widget.company.isTrusted == true) SvgPicture.asset('assets/icons/trust.svg',height: 22,)
                      ],
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "${widget.company.about ?? ''}",
                        style: TextStyle(
                            fontSize: 10,
                            color: MyColors.bgGreySecondary,
                            fontWeight: FontWeight.w100),
                        maxLines: 2,
                      ),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RateWidget(widget.company.averageRate),
                          if (!widget.showControl)
                            Row(
                              children: [
                                IconButton(
                                    icon: Icon(Icons.phone),
                                    color: MyColors.bgGreyBase,
                                    onPressed: _call),
                                IconButton(
                                    icon: SvgPicture.asset(
                                        'assets/icons/whatsapp.svg'),
                                    color: MyColors.bgGreyBase,
                                    onPressed: _chat),
                                IconButton(
                                    icon: Icon(widget.company.hasFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border),
                                    color: widget.company.hasFavorite
                                        ? Colors.redAccent
                                        : MyColors.bgGreyBase,
                                    onPressed: _favorite),
                              ],
                            ),
                          if (widget.showControl)
                            Row(
                              children: [
                                IconButton(
                                    icon: Icon(Icons.delete),
                                    color: Colors.red,
                                    onPressed: _deleteConfirmation),
                                IconButton(
                                    icon: Icon(Icons.edit),
                                    color: MyColors.bgGreyBase,
                                    onPressed: _edit),
                              ],
                            ),
                        ],
                      ),
                    )
                  ],
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  _call() async {
    String _url = 'tel://${widget.company.phone}';
    return await canLaunch(_url)
        ? await launch(_url)
        : Utils.errorToast(BaseHelper.globalKey!.currentContext!, 'unexpected_error'.tr());
  }

  _chat() async {
    String _url = 'https://wa.me/${widget.company.whatsapp}';
    return await canLaunch(_url)
        ? await launch(_url)
        : Utils.errorToast(BaseHelper.globalKey!.currentContext!, 'unexpected_error'.tr());
  }

  _favorite() async {
    if (!Utils.checkAuth()) {
      Utils.errorToast(context, "must_login".tr());
    } else {
      try{
        var res = await ApiController.post(
            'company/${widget.company.id}/toggle-favorite');
        if (res['data'] != true && widget.onUnFav != null) {
          widget.onUnFav!(widget.company);
        }
        setState(() {
          widget.company.hasFavorite = res['data'];
        });
      }catch(e){
        if(e is AccountDisabledException){
          Utils.errorToast(context, 'disabled_account_message'.tr());
        }
        else{
          Utils.errorToast(context, 'unexpected_error'.tr());
        }
      }
    }
  }

  _deleteConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('delete_confirmation'.tr(),style: TextStyle(fontSize: 18),),
        content: Text('delete_text'.tr(),style: TextStyle(fontSize: 12),),
        actions: [
          TextButton(onPressed: () async {
            _delete().then((_) => Navigator.of(context).pop());
          }, child:  Text('confirm'.tr(),style: TextStyle(fontSize: 14,color: Colors.red),)),
          TextButton(onPressed: (){
            Navigator.of(context).pop();
          }, child:  Text('cancel'.tr())),
        ],
      ),
    );
  }

 Future _delete() async {
    if (!Utils.checkAuth()) {
      Utils.errorToast(
          BaseHelper.globalKey!.currentContext!, "must_login".tr());
    } else {
      LoadingProgress.push(context);
      try{
        var res = await ApiController.delete('company/${widget.company.id}');
        if (res['success']) {
          if (widget.onDelete != null) widget.onDelete!(widget.company);
          Utils.successToast(context, 'company_deleted'.tr());
        }
        LoadingProgress.pop(context);
        return;
      }
      catch(e){
        if(e is AccountDisabledException){
          Utils.errorToast(context, 'disabled_account_message'.tr());
        }
        else{
          Utils.errorToast(context, 'unexpected_error'.tr());
        }

        return;
      }
    }
  }

  void _edit() {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => CompanyUpdateScreen(company: widget.company,),)).then((value){
      if(widget.afterUpdate != null )widget.afterUpdate!(value);
    });
  }
}
