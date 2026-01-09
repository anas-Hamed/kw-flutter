import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:flutter/material.dart';
class ContactRow extends StatelessWidget {
  final String actionName;
  final String value;
  final Widget icon;
  final Function action;

  const ContactRow({
    Key? key,
    required this.value,
    required this.icon,
    required this.action,
    required this.actionName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        icon,
        SizedBox(
          width: 8,
        ),
        Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$value",
                  textDirection: TextDirection.ltr,
                  style: TextStyle(fontSize: 16),
                ),
                Row(
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Container(
                            width: 2,
                            height: 18,
                            color: MyColors.bgGreyAccent,
                          ),
                        ),
                        SizedBox(
                          height: 4,
                        )
                      ],
                    ),
                    TextButton(
                        onPressed: () => action(), child: Text("$actionName"))
                  ],
                ),
              ],
            ))
      ],
    );
  }
}