import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Day.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

late bool isAr;

class WorkTimeShow extends StatefulWidget {
  final List<Day>? days;

  const WorkTimeShow({Key? key, required this.days}) : super(key: key);

  @override
  _WorkTimeShowState createState() => _WorkTimeShowState();
}

class _WorkTimeShowState extends State<WorkTimeShow> {
  @override
  Widget build(BuildContext context) {
    isAr = context.locale.toString() == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        SizedBox(
          height: 8,
        ),
        Text(
          LocaleKeys.work_time.tr(),
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ...widget.days!.map((e) {
                return DayRow(day: e);
              }).toList()
            ],
          ),
        )
      ],
    );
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
        Container(
          clipBehavior: Clip.hardEdge,
          height: 30,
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
                child: Center(
                  child: Text(
                    "${widget.day.name}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Center(
                        child: widget.day.active
                            ? Text(
                          '${widget.day.startTime}',
                          style: TextStyle(
                              fontWeight: FontWeight.normal),
                          maxLines: 1,
                        )
                            : Text('__'),
                      ),
                      Text("|"),
                      Center(
                        child: widget.day.active
                            ? Text(
                          '${widget.day.endTime}',
                          style:
                          TextStyle(fontWeight: FontWeight.normal),
                          maxLines: 1,
                        )
                            : Text('__'),
                      ),
                    ],
                  ),
                  decoration: BoxDecoration(
                      color: MyColors.bgGreyAccent),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 4,
        )
      ],
    );
  }
}
