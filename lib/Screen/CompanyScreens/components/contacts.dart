import 'package:explorer_app/Components/contact_row.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:explorer_app/Helpers/Utils.dart';
class Contacts extends StatefulWidget {
  final Company company;
  const Contacts({Key? key, required this.company}) : super(key: key);

  @override
  _ContactsState createState() => _ContactsState();
}

class _ContactsState extends State<Contacts> {
  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "contacts".tr(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(children: [
              ContactRow(
                value: widget.company.phone,
                icon: Icon(Icons.phone),
                actionName: "call".tr(),
                action: _call,
              ),
              if(widget.company.whatsapp != null)ContactRow(
                value: widget.company.whatsapp!,
                icon: SvgPicture.asset(
                    'assets/icons/whatsapp.svg',
                    height: 23,
                    color: Colors.black),
                actionName: "chat".tr(),
                action: _chat,
              ),
              if(widget.company.email != null) ContactRow(
                value: widget.company.email!,
                icon: Icon(
                  Icons.email,
                  size: 28,
                ),
                actionName: "chat".tr(),
                action: _email,
              ),
            ]))
      ],
    );
  }

  _call() async {
    String _url = 'tel://${widget.company.phone}';
    return await canLaunch(_url)
        ? await launch(_url)
        : Utils.errorToast(context, 'error');
  }

  _chat() async {
    String _url = 'https://wa.me/${widget.company.whatsapp}';
    return await canLaunch(_url)
        ? await launch(_url)
        : Utils.errorToast(context, 'error');
  }

  _email() async {
    String _url = 'mailto:${widget.company.whatsapp}';
    return await canLaunch(_url)
        ? await launch(_url)
        : Utils.errorToast(context, 'error');
  }
}
