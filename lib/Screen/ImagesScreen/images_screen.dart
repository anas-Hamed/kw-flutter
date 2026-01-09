import 'dart:io';

import 'package:explorer_app/Helpers/cropable_image.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart' as L;

class ImagesScreen extends StatefulWidget {
  const ImagesScreen({Key? key}) : super(key: key);

  @override
  _ImagesScreenState createState() => _ImagesScreenState();
}

class _ImagesScreenState extends State<ImagesScreen> {
  int activeIndex = 0;
  CarouselController carouselController = CarouselController();
  List<CropableImage> initialImages = [];
  List<CropableImage> images = [];
  List<Widget> loadingImages = [];
  bool imagesLoading = true;
  int imagesCount = 0;

  @override
  void initState() {
    super.initState();
    getImage();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.black.withOpacity(.3),
      appBar: AppBar(
        title: Text('crop_images'.tr()),
        actions: [
          IconButton(
            icon: Icon(
              Icons.check,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () async {
              Navigator.of(context).pop(images);
            },
          )
        ],
      ),
      body: Container(
        height: SizeConfig.height,
        child: imagesLoading
            ? croppingWidgetStatus()
            : Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'manual_crop_note'.tr(),
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                  Expanded(
                      child: CarouselSlider.builder(
                          carouselController: carouselController,
                          itemCount: images.length,
                          itemBuilder: (BuildContext context, i, realIndex) {
                            return Center(
                              child: Stack(
                                children: [
                                  Image.file(File(images[i].croppedImage.path),
                                      fit: BoxFit.contain),
                                  Positioned(
                                      child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        color: Colors.black.withOpacity(.3),
                                      ),
                                      child: IconButton(
                                        icon: Icon(
                                          Icons.crop,
                                          color: Colors.white,
                                          size: 30,
                                        ),
                                        onPressed: () async {
                                          var file = await Utils.cropRatioImage(
                                              images[i].image,
                                              xRatio: 10,
                                              yRatio: 4,
                                              cropStyle: CropStyle.rectangle);
                                          if (file != null)
                                            images[i].croppedImage = file;
                                          setState(() {});
                                        },
                                      ),
                                    ),
                                  ))
                                ],
                              ),
                            );
                          },
                          options: CarouselOptions(
                              enableInfiniteScroll: false,
                              autoPlay: false,
                              viewportFraction: 1,
                              height: double.infinity,
                              initialPage: activeIndex,
                              onPageChanged: (index, _) {
                                setState(() {
                                  activeIndex = index;
                                });
                              }))),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ...images
                            .asMap()
                            .map((index, e) => MapEntry(
                                index,
                                ThumbImageWidget(
                                  item: e,
                                  index: index,
                                  activeIndex: activeIndex,
                                  onTap: () {
                                    carouselController.jumpToPage(index);
                                    setState(() {
                                      activeIndex = index;
                                    });
                                  },
                                )))
                            .values
                            .toList(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    ));
  }

  Widget loadingImageWidget() {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        width: SizeConfig.width / 6,
        height: SizeConfig.width / 6,
        decoration:
            BoxDecoration(border: Border.all(color: MyColors.accentColor)),
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }

  void getImage() async {
    List<CropableImage> data = await Utils.pickMultiImages();
    if (data.length == 0) {
      Navigator.of(context).pop();
      Utils.sendToast(context, 'no_image_selected'.tr());
    } else {
      setState(() {
        initialImages.addAll(data);
      });
      await autoCropImages();
      setState(() {
        imagesLoading = false;
      });
    }
  }

  Widget croppingWidgetStatus() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'cropping_text'.tr(),
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          initialImages.length > 0
              ? Text(
                  'crop_from_count'
                      .tr(args: ['$imagesCount', '${initialImages.length}']),
                  style: TextStyle(color: Colors.white, fontSize: 13),
                )
              : Text(
                  'processing'.tr(),
                  style: TextStyle(color: Colors.white, fontSize: 13),
                )
        ],
      ),
    );
  }

  Future<void> autoCropImages() async {
    for (CropableImage image in initialImages) {
      CropableImage? result = await Utils.autCropImage(image);
      if (result != null) {
        images.add(result);
        setState(() {
          imagesCount++;
        });
      }
    }
  }
}

class ThumbImageWidget extends StatelessWidget {
  final Function onTap;
  final int index, activeIndex;
  final CropableImage item;

  const ThumbImageWidget(
      {Key? key,
      required this.onTap,
      required this.index,
      required this.activeIndex,
      required this.item})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Container(
            decoration: BoxDecoration(
                border: index == activeIndex
                    ? Border.all(color: MyColors.accentColor)
                    : null),
            child: Image.file(
              File(item.croppedImage.path),
              fit: BoxFit.contain,
              alignment: Alignment.center,
              width: SizeConfig.width / 6,
              height: SizeConfig.width / 6,
            ),
          ),
        ));
  }
}
