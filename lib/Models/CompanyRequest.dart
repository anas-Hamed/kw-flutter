import 'dart:io';
import 'package:dio/dio.dart';
import 'package:explorer_app/Helpers/Utils.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Models/Day.dart';
import 'package:explorer_app/Models/ImageItem.dart';

class CompanyRequest {
  int? id;
  String? arName, enName, about, phone, whatsapp, email;
  String? website, facebook, twitter, snapchat, linkedin, instagram,comingImage;
  File? image;
  List<File> images = [];
  List<int> imagesToDelete = [];
  List<ImageItem> comingImages = [];
  List<Day> workTimes = [
    Day(day: 1, id: 1),
    Day(day: 2, id: 2),
    Day(day: 3, id: 3),
    Day(day: 4, id: 4),
    Day(day: 5, id: 5),
    Day(day: 6, id: 6),
    Day(day: 7, id: 7, active: false),
  ];
  List<String> tags = [];
  Map<String, double> location = {};
  int? categoryId;

  Future<FormData> toFormData() async {
    Map<String, dynamic> map = {
      'id': id,
      'ar_name': arName,
      'en_name': enName,
      'about': about,
      'phone': phone,
      'whatsapp': whatsapp,
      'email': email,
      'website': website,
      'facebook': facebook,
      'twitter': twitter,
      'snapchat': snapchat,
      'linkedin': linkedin,
      'instagram': instagram,
      'work_times': workTimes.map((e) => e.toMap()).toList(),
      'images_to_delete[]': imagesToDelete,
      'tags[]': tags.toList(),
      'location': location.isNotEmpty ? location : {},
      'category_id': categoryId,
    };
    if (image != null) {
      map['image'] = await Utils.getMultipart(image!);
    }
    if (images.length > 0) {
      map['images[]'] = await Utils.getMultipartFiles(images);
    }
    return FormData.fromMap(map);
  }

  static CompanyRequest fromCompany(Company company) {
    CompanyRequest request = CompanyRequest();
    request.id = company.id;
    request.arName = company.arName;
    request.enName = company.enName;
    request.about = company.about;
    request.phone = company.phone;
    request.whatsapp = company.whatsapp;
    request.email = company.email;
    request.website = company.website;
    request.facebook = company.facebook;
    request.twitter = company.twitter;
    request.snapchat = company.snapchat;
    request.linkedin = company.linkedin;
    request.instagram = company.instagram;
    request.workTimes = company.workTimes;
    request.tags = company.tags;
    request.location = company.location != null ?company.location!.toMap() : {};
    request.categoryId = company.categoryId;
    request.comingImages = company.images;
    request.comingImage = company.image;
    return request;
  }

  static CompanyRequest empty() {
    return CompanyRequest();
  }
}
