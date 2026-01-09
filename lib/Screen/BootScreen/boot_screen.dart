import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
class BootScreen extends StatelessWidget {
  final Widget child;
  const BootScreen({Key? key,required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return child;
  }
}
