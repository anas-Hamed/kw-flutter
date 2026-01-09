import 'dart:io';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:bloc_stuff/Models/Auth.dart';
import 'package:explorer_app/Screen/AuthScreens/LoginScreen/choose_login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'cropable_image.dart';
import 'package:image/image.dart' as Img;
import 'package:easy_localization/easy_localization.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'dart:math';
import 'package:http_parser/http_parser.dart';

class Utils {
  static Future<File?> pickImage({Future<File?> Function(File file)? cropImage}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? result = await picker.pickImage(source: ImageSource.gallery);
    if (result == null) return null;
    File image = File(result.path);
    if (cropImage == null) return image;
    return cropImage(image);
  }

  static Future<List<CropableImage>> pickMultiImages({bool autoCrop: false}) async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> result = await picker.pickMultiImage();
    if (result.isEmpty) return [];
    List<CropableImage> images = result.map((e) {
      File file = File(e.path);
      return CropableImage(file, file);
    }).toList();
    return images;
  }

  static Future<File?> cropSquareImage(File imageFile) async {
    CroppedFile? file = await ImageCropper().cropImage(
        compressQuality: 70,
        compressFormat: ImageCompressFormat.jpg,
        sourcePath: imageFile.path,
        aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        cropStyle: CropStyle.circle,
        uiSettings: [
          AndroidUiSettings(
              hideBottomControls: true,
              toolbarColor: MyColors.primaryColor,
              toolbarWidgetColor: Colors.white,
              toolbarTitle: 'crop_image'.tr())
        ]);
    return file?.path == null ? null : File(file!.path);
  }

  static Future<File?> cropRatioImage(File imageFile,
      {double xRatio = 1,
      double yRatio = 1,
      int quality = 50,
      String? title,
      ImageCompressFormat format = ImageCompressFormat.png,
      CropStyle cropStyle = CropStyle.circle}) async {
    CroppedFile? file = await ImageCropper().cropImage(
        compressQuality: quality,
        compressFormat: format,
        sourcePath: imageFile.path,
        aspectRatio: CropAspectRatio(ratioX: xRatio, ratioY: yRatio),
        cropStyle: cropStyle,
        uiSettings: [
          AndroidUiSettings(
              hideBottomControls: true,
              toolbarColor: MyColors.primaryColor,
              toolbarWidgetColor: Colors.white,
              toolbarTitle: title ?? 'crop_image'.tr())
        ]);

    return file?.path == null ? null : File(file!.path);
  }

  static sendToast(context, String message, {Color color: Colors.grey, Color textColor: Colors.black, IconData icon: Icons.check}) {
    FToast fToast = FToast();
    fToast.init(context);
    Widget toast = Container(
      width: SizeConfig.width * 3 / 4,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        color: color,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 12.0,
          ),
          Expanded(child: Text(message, style: TextStyle(color: textColor))),
        ],
      ),
    );
    fToast.showToast(
      child: toast,
      gravity: ToastGravity.BOTTOM,
      toastDuration: Duration(seconds: 2),
    );
  }

  static successToast(context, String message) {
    sendToast(context, message, color: Colors.greenAccent, textColor: Colors.white);
  }

  static errorToast(context, String message) {
    sendToast(context, message, color: Colors.redAccent, icon: Icons.close, textColor: Colors.white);
  }

  static checkAuth() {
    return Auth.instance!.loggedIn;
  }

  static mustAuth({String? redirect, required Function onPass}) async {
    if (!checkAuth()) {
      await Navigator.of(BaseHelper.globalKey!.currentContext!).push(MaterialPageRoute(
        builder: (context) => ChooseLoginScreen(redirect: redirect ?? '/'),
      ));
    } else {
      onPass();
    }
  }

  static String getCroppedFileName(String s) {
    var list = s.split('/');
    var fileName = list.last;
    list.remove(fileName);
    var path = list.join('/');

    return path + "/cropped_" + fileName;
  }

  static Future<CropableImage?> autCropImage(CropableImage element) async {
    File file = element.image;

    var image = Img.decodeJpg(file.readAsBytesSync());
    if (image != null) {
      int width = (image.width).round();
      int height = (image.width * 4 / 10).round();

      if (image.height < height) {
        width = (image.height * 10 / 4).round();
        height = image.height;
      }

      if (((image.width).round() / (image.height).round()) != 10 / 4) {
        var croppedImage = Img.copyCrop(image, x: 0, y: 0, width: width, height: height);

        File cropped = await File(Utils.getCroppedFileName(element.image.path)).writeAsBytes(Img.encodeJpg(croppedImage));
        return CropableImage(file, cropped);
      }
    }

    return CropableImage(file, file);
  }

  static Future<File> urlToFile(String imageUrl) async {
    var rng = new Random();
    Directory tempDir = await getTemporaryDirectory();
    String tempPath = tempDir.path;
    File file = new File('$tempPath' + (rng.nextInt(100)).toString() + '.png');
    http.Response response = await http.get(Uri.parse(imageUrl));
    await file.writeAsBytes(response.bodyBytes);
    return file;
  }

  static SystemUiOverlayStyle whiteStatusBar() {
    return SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
      statusBarColor: MyColors.bgWhite,
    );
  }

  static SystemUiOverlayStyle primaryStatusBar() {
    return SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      statusBarColor: MyColors.primaryColor,
    );
  }

  static Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('location_service_disabled'.tr());
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }
    return await Geolocator.getCurrentPosition();
  }

  static Future<MultipartFile> getMultipart(File image) async {
    return await MultipartFile.fromFile(image.path, filename: 'profile-image', contentType: MediaType('image', 'jpg'));
  }

  static Future<List<MultipartFile>> getMultipartFiles(List<File> images) async {
    List<MultipartFile>? result = [];
    for (var image in images) {
      MultipartFile img = await getMultipart(image);
      result.add(img);
    }
    return result;
  }
}
