import 'dart:ui';

import 'package:explorer_app/Components/my_button.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Day.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

late bool isAr;

class WorkTimeEdit extends StatefulWidget {
  final List<Day> days;
  const WorkTimeEdit({Key? key, required this.days}) : super(key: key);

  @override
  _WorkTimeEditState createState() => _WorkTimeEditState();
}

class _WorkTimeEditState extends State<WorkTimeEdit> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    isAr = context.locale.toString() == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(LocaleKeys.work_time.tr()),
                 Text('*',style: TextStyle(color: Colors.red),)
              ],
            ),
            TextButton(onPressed: (){
              showEditDialog().then((value){
                if(value != null){
                  setState(() {
                    widget.days.forEach((element) {
                      element.startTime = value.startTime;
                      element.endTime = value.endTime;
                      element.active = true;
                    });
                  });
                }
              });
            }, child: Text('edit_all'.tr()))
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ...widget.days.map((e) {
                return DayRow(day: e);
              }).toList()
            ],
          ),
        )
      ],
    );
  }


  Future showEditDialog(){
    return showDialog(context: this.context, builder: (context) {
      Day day = Day(id:1,day: 8);
      return BackdropFilter(
          child: StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                scrollable: false,
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('edit_all'.tr()),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: MaterialButton(
                                materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                                onPressed: () async {
                                  if (day.active) {
                                    await day.setStart(context);
                                    setState(() {});
                                  }
                                },
                                child: day.active
                                    ? Text(
                                  '${day.startTime}',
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
                                if (day.active) {
                                  await day.setEnd(context);
                                  setState(() {});
                                }
                              },
                              child: day.active
                                  ? Text(
                                '${day.endTime}',
                                style:
                                TextStyle(fontWeight: FontWeight.normal),
                                maxLines: 1,
                              )
                                  : Text('__'))),
                        ],
                      ),
                      decoration: BoxDecoration(
                          color: MyColors.bgGreyAccent),
                    ),
                    MyButton(onPress: () async {
                      Navigator.of(context).pop(day);
                    }, label: "${LocaleKeys.accept.tr()}")
                  ],
                ),
              );
            },
          ),
          filter: ImageFilter.blur(sigmaX: 5,sigmaY: 5));
    });
  }
}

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
}
