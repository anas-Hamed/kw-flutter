import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:url_launcher/url_launcher.dart';
import 'package:explorer_app/Helpers/Utils.dart';
class DirectChatButton extends StatefulWidget {
  final Company company;
  const DirectChatButton({Key? key,required this.company}) : super(key: key);

  @override
  _DirectChatButtonState createState() => _DirectChatButtonState();
}

class _DirectChatButtonState extends State<DirectChatButton> {
  @override
  Widget build(BuildContext context) {
    return widget.company.whatsapp != null ? ElevatedButton(
      style: ButtonStyle(
          padding: MaterialStateProperty.all(EdgeInsets.all(16)),
          backgroundColor: MaterialStateProperty.all(Colors.green),
          elevation: MaterialStateProperty.all(0),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(borderRadius: BorderRadius.zero))),
      onPressed: _chat,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('direct_contact'.tr()),
          SizedBox(
            width: 8,
          ),
          SvgPicture.asset('assets/icons/whatsapp.svg',
              height: 23, color: Colors.white)
        ],
      ),
    ) : Center();

  }

  _chat() async {
    String _url = 'https://wa.me/${widget.company.whatsapp}';
    return await canLaunch(_url)
        ? await launch(_url)
        : Utils.errorToast(context, 'error');
  }
}
