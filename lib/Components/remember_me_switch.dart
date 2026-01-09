import 'package:flutter/material.dart';

import '../Helpers/my_colors.dart';
import 'package:easy_localization/easy_localization.dart' as L;

class RememberMeSwitch extends StatefulWidget {
  final Function(bool) onchange;

  const RememberMeSwitch({Key? key, required this.onchange}) : super(key: key);

  @override
  State<RememberMeSwitch> createState() => _RememberMeSwitchState();
}

class _RememberMeSwitchState extends State<RememberMeSwitch> {
  bool rememberMe = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Switch(
            activeColor: MyColors.accentColor,
            value: rememberMe,
            onChanged: (value) {
              setState(() {
                rememberMe = value;
                widget.onchange(value);
              });
            }),
        Text('remember_me'.tr()),
      ],
    );
  }
}
