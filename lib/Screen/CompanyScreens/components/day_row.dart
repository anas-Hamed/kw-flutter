import 'package:flutter/material.dart';

import '../../../Helpers/my_colors.dart';
import '../../../Models/Day.dart';
import 'package:easy_localization/easy_localization.dart';
class DayRow extends StatefulWidget {
  final Day day;

  const DayRow({Key? key, required this.day}) : super(key: key);

  @override
  _DayRowState createState() => _DayRowState();
}

class _DayRowState extends State<DayRow> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              widget.day.active = !widget.day.active;
            });
          },
          child:Container(
            clipBehavior: Clip.hardEdge,
            height: 35,
            decoration: BoxDecoration(
              color: widget.day.active
                  ? MyColors.accentColor
                  : MyColors.bgGreySecondary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 90,
                  child: Text(
                    "${widget.day.name}",
                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 13),
                    overflow: TextOverflow.ellipsis,
                  ),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                  decoration: BoxDecoration(
                      color: widget.day.active
                          ? MyColors.accentColor
                          : MyColors.bgGreySecondary,
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(isAr ? 8 : 0),
                          bottomRight: Radius.circular(isAr ? 8 : 0),
                          topLeft: Radius.circular(isAr ? 0 : 8),
                          bottomLeft: Radius.circular(isAr ? 0 : 8))),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: MaterialButton(
                              materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                              onPressed: () async {
                                if (widget.day.active) {
                                  await widget.day.setStart(context);
                                  setState(() {});
                                }
                              },
                              child: widget.day.active
                                  ? Text(
                                '${widget.day.startTime}',
                                style:
                                TextStyle(fontWeight: FontWeight.normal),
                                maxLines: 1,
                              )
                                  : Text('__')),
                        ),
                        Text("|"),
                        Expanded(child: MaterialButton(
                            materialTapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                            onPressed: () async {
                              if (widget.day.active) {
                                await widget.day.setEnd(context);
                                setState(() {});
                              }
                            },
                            child: widget.day.active
                                ? Text(
                              '${widget.day.endTime}',
                              style:
                              TextStyle(fontWeight: FontWeight.normal),
                              maxLines: 1,
                            )
                                : Text('__'))),
                        SizedBox(
                          height: 12,
                          child: Checkbox(
                              value: widget.day.active,
                              onChanged: (value) async {
                                setState(() {
                                  widget.day.active = value!;
                                });
                              }),
                        )
                      ],
                    ),
                    decoration: BoxDecoration(
                        color: MyColors.bgGreyAccent),
                  ),
                )
              ],
            ),
          ),
        ),
        SizedBox(
          height: 4,
        )
      ],
    );
  }

  get isAr => context.locale.toString() == 'ar';
}