import 'package:explorer_app/Models/ImageItem.dart';

import 'Category.dart';
import 'Day.dart';
class LatLngLocation{
  double lat;
  double lng;
  LatLngLocation(this.lat,this.lng);
  LatLngLocation.fromJson(json) : lat = json['lat'] is String ? double.parse(json['lat']):json['lat'],
  lng = json['lng'] is String ? double.parse(json['lng']):json['lng'];


  toMap(){
    return {
      "lat": lat,
      "lng" : lng
    };
  }
}
class Company{
  int id;
  dynamic averageRate;
  int? categoryId,userId;
  String arName,enName,phone,image;
  String? website,instagram,whatsapp,facebook,linkedin,twitter,snapchat,email,about;
  List<String> tags = [];
  LatLngLocation? location;
  bool? isActive, hasPaid,isTrusted;
  bool hasFavorite ;
  Category? category ;
  List<ImageItem> images = [];
  List<Day> workTimes = [];


  Company.fromJson(json) :
        id =json['id'],
        categoryId = json['category_id'],
        averageRate = json['average_rate'],
        userId =json['user_id'],
        enName =json['en_name'],
        arName =json['ar_name'],
        email =json['email'],
        phone =json['phone'],
        whatsapp =json['whatsapp'],
        about =json['about'],
        image =json['image'],
        website =json['website'],
        instagram =json['instagram'],
        facebook =json['facebook'],
        linkedin =json['linkedin'],
        twitter =json['twitter'],
        snapchat =json['snapchat'],
        location = json['location'] != null && json['location'].isNotEmpty && json['location']['lat'] != null && json['location']['lng'] != null ? LatLngLocation.fromJson(json['location']) : null ,
        isActive = json['is_active'] != null? json['is_active']  == 1:true,
        hasPaid = json['has_paid'] != null ? json['has_paid'] == 1 :true,
        isTrusted = json['is_trusted'] != null ? json['is_trusted'] == 1 : false,
        tags = json['tags'] != null ? json['tags'].cast<String>().toList():[],
        workTimes = json['work_times'] != null ? json['work_times'].map((el) => Day.fromJson(el)).cast<Day>().toList() : [],
        hasFavorite = json['has_favorite']  == 1,
        category = json['category'] != null ? Category.fromJson(json['category']) : null,
        images = json['images'] != null ? json['images'].map((el) => ImageItem.fromJson(el)).cast<ImageItem>().toList() : [];


}