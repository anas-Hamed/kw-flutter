import 'dart:io';

import 'package:explorer_app/Helpers/utils.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import '../../../Helpers/my_colors.dart';

class LogoImageSetter extends StatelessWidget {
  const LogoImageSetter({
    Key? key,
    required this.image,
    required this.onSetImage,
    this.error, this.comingImage,
  }) : super(key: key);

  final File? image;
  final String? comingImage;
  final String? error;
  final Function(File file) onSetImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 185,
          child: Center(
            child: InkWell(
              onTap: () async {
                final File? file =
                await Utils.pickImage(cropImage: Utils.cropSquareImage);
                if (file == null) return;
                onSetImage(file);
              },
              child: (image != null || comingImage != null)
                  ? CircleAvatar(
                radius: SizeConfig.width / 6,
                backgroundImage: imageThumb()  ,
                child: Icon(Icons.camera),
              )
                  : CircleAvatar(
                radius: SizeConfig.width / 6,
                child: Icon(Icons.camera),
              ),
            ),
          ),
          decoration: BoxDecoration(
              color: MyColors.bgGreyAccent,
              borderRadius: BorderRadius.circular(10),
              border: error != null ? Border.all(color: Colors.red) : null),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8.0),
          child: Text(
            '${error ?? ''}',
            style: TextStyle(color: Colors.red, fontSize: 11),
          ),
        ),
      ],
    );
  }

  imageThumb() {
    if(image != null){
      return FileImage(image!);
    }
    else{
      return   NetworkImage(comingImage!);
    }
  }
}