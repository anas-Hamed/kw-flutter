import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DoubleClickToClose extends StatelessWidget {
  DateTime? lastPressTime;
  final Widget child;

  DoubleClickToClose({required this.child});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: child,
    );
  }

  Future<bool> onWillPop() async {
    DateTime currentTime = DateTime.now();

    bool allowExit = lastPressTime != null &&
        currentTime.difference(lastPressTime ?? currentTime) <
            Duration(seconds: 3);

    if (allowExit) {
      return true;
    } else {
      lastPressTime = currentTime;
      Fluttertoast.showToast(
          msg: "Double Click to exit app",
          backgroundColor: Colors.black,
          textColor: Colors.white);
      return false;
    }
  }
}
