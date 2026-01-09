import 'dart:io';

import 'package:explorer_app/Helpers/cropable_image.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/ImageItem.dart';
import 'package:explorer_app/Screen/ImagesScreen/images_screen.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:image_cropper/image_cropper.dart';

class MultiImageCropper extends StatefulWidget {
  final Function(dynamic) onImagesChanged;
  final Function(dynamic, dynamic) onRemoveImage;
  final Function(dynamic, dynamic)? onRemoveOldImage;
  final List<CropableImage> images;
  final List<ImageItem>? oldImages;
  final Map<dynamic, dynamic> validation;

  const MultiImageCropper({
    Key? key,
    required this.onImagesChanged,
    required this.images,
    required this.onRemoveImage,
    required this.validation,
    this.oldImages,
    this.onRemoveOldImage,
  }) : super(key: key);

  @override
  _MultiImageCropperState createState() => _MultiImageCropperState();
}

class _MultiImageCropperState extends State<MultiImageCropper> {
  List<CropableImage> images = [];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                'image_ratio_is'.tr(),
                style: TextStyle(fontSize: 12),
              ),
              if(widget.images.length + widget.oldImages!.length <= 10) Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8.0, vertical: 16),
                child: InkWell(
                  onTap: () async {
                    final File? file = await Utils.pickImage();
                    if (file == null) return;
                    File? image =
                    await Utils.cropRatioImage(file,xRatio: 10,yRatio: 4,title: null,cropStyle: CropStyle.rectangle);
                    if (image != null) images.add(CropableImage(file, image));
                    setState(() {
                      widget.onImagesChanged(images);
                      images = [];
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Icon(Icons.image, size: 32),
                        Text('add_image'.tr())
                      ],
                    ),
                    decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(.3),
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),

              Column(
                children: [
                  ...oldImages(),
                  ...selectedImage(),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> selectedImage() {
    return widget.images
        .asMap()
        .map((index, e) => MapEntry(
            index,
            Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 4),
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: widget.validation['images.$index'] != null
                                  ? Colors.red
                                  : MyColors.primaryColor,
                              width: 0.2)),
                      child:
                          Image.file(e.croppedImage, width: SizeConfig.width),
                    ),
                    Text(
                      '${widget.validation['images.$index'] ?? ''}',
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    )
                  ],
                ),
                Positioned(
                    top: 5,
                    left: 5,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: InkWell(
                            onTap: () async {
                              var file = await Utils.cropRatioImage(
                                  widget.images[index].image,
                                  xRatio: 10,
                                  yRatio: 4,
                                  cropStyle: CropStyle.rectangle);
                              if (file != null)
                                widget.images[index].croppedImage = file;
                              setState(() {});
                            },
                            child: Container(
                              width: 30,
                              height: 30,
                              child: Center(
                                child: Icon(
                                  Icons.crop,
                                  color: Colors.white,
                                ),
                              ),
                              decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(100)),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                widget.onRemoveImage(e, index);
                              });
                            },
                            child: Container(
                              width: 30,
                              height: 30,
                              child: Center(
                                child: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                ),
                              ),
                              decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(100)),
                            ),
                          ),
                        ),
                      ],
                    ))
              ],
            )))
        .values
        .toList();
  }

  List<Widget> oldImages() {
    return widget.oldImages != null
        ? widget.oldImages!
            .asMap()
            .map((index, e) => MapEntry(
                index,
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 4),
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color:
                                      widget.validation['images.$index'] != null
                                          ? Colors.red
                                          : MyColors.primaryColor,
                                  width: 0.2)),
                          child: Image.network(e.path, width: SizeConfig.width),
                        ),
                        Text(
                          '${widget.validation['images.$index'] ?? ''}',
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        )
                      ],
                    ),
                    Positioned(
                        top: 5,
                        left: 5,
                        child: InkWell(
                          onTap: () {
                            if (widget.onRemoveOldImage != null)
                              widget.onRemoveOldImage!(e, index);
                          },
                          child: Container(
                            width: 30,
                            height: 30,
                            child: Center(
                              child: Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                            ),
                            decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(100)),
                          ),
                        ))
                  ],
                )))
            .values
            .toList()
        : [];
  }
}
