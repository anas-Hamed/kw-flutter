import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:flutter/material.dart';

class MyButton extends StatefulWidget {
  final Function onPress;
  final String label;

  const MyButton(
      {Key? key, required this.onPress, required this.label})
      : super(key: key);

  @override
  _MyButtonState createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(backgroundColor: MaterialStateProperty.all(MyColors.primaryColor)),
        onPressed: () { widget.onPress(); }, child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('${widget.label}'),
      ),),
    );
  }
}
