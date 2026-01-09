import 'package:flutter/material.dart';
import 'package:explorer_app/l10n/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
class Day{
  int? id;
  int day;
  String startTime ,endTime ;
  bool active ;


  Day({this.startTime = "8:00", this.endTime = "20:00", this.active = true, required this.day, required this.id});

  Day.fromJson(json): this.id = json['id'],this.startTime = json['start_time'],this.endTime = json['end_time'],this.day = json['day'],this.active = json['active'];

  setStart(BuildContext context) async{
    TimeOfDay? value = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if(value != null){
      this.startTime = " ${value.hour}:${value.minute}";
    }
  }

  setEnd(BuildContext context) async{
    TimeOfDay? value = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if(value != null){
      this.endTime = " ${value.hour}:${value.minute}";
    }
  }


  get name {
    Map<int,dynamic> dayNames = {
      1:LocaleKeys.saturday.tr(),
      2:LocaleKeys.sunday.tr(),
      3:LocaleKeys.monday.tr(),
      4:LocaleKeys.tuesday.tr(),
      5:LocaleKeys.wednesday.tr(),
      6:LocaleKeys.thursday.tr(),
      7:LocaleKeys.friday.tr(),
      8: 'all_days'.tr()
    };
    return  dayNames[this.day] ?? '---';
  }

  toMap(){
    return {
      'id' : id,
      'day' : day,
      'start_time' : startTime ,
      'end_time' : endTime ,
      'active' : active ? 1: 0,
    };
  }
}