import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:explorer_app/Helpers/cropable_image.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:image_cropper/image_cropper.dart';
class ImagesScreen2 extends StatefulWidget {

  const ImagesScreen2({Key? key}) : super(key: key);

  @override
  _ImagesScreen2State createState() => _ImagesScreen2State();
}

class _ImagesScreen2State extends State<ImagesScreen2> {
  int activeIndex = 0;
  CarouselController carouselController = CarouselController();
  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: FutureBuilder(
          future:  Utils.pickMultiImages(autoCrop: false),
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.done){
              List<CropableImage> images = snapshot.data as List<CropableImage>;
              return Container(
                height: SizeConfig.height,
                child: Column(
                  children: [
                    Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.crop,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                    onPressed: () async {
                                      var file = await Utils.cropRatioImage(
                                          images[activeIndex].image,xRatio: 10,yRatio: 3,cropStyle: CropStyle.rectangle);
                                      if(file != null) images[activeIndex].croppedImage = file;
                                      setState(() {});
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                    onPressed: () async {
                                      Navigator.of(context).pop(images);
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                                child: Center(
                                    child: CarouselSlider.builder(
                                        carouselController: carouselController,
                                        itemCount: images.length,
                                        itemBuilder: (BuildContext context, i, realIndex) {
                                          return Image.file(images[i].croppedImage,fit: BoxFit.contain);
                                        },
                                        options: CarouselOptions(
                                            enableInfiniteScroll: false,
                                            autoPlay: false,
                                            viewportFraction: 1,
                                            height: double.infinity,
                                            initialPage: activeIndex,
                                            onPageChanged: (index,_){
                                              setState(() {
                                                activeIndex = index;
                                              });
                                            })

                                    ))),
                          ],
                        )),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: images
                            .asMap()
                            .map((index, e) => MapEntry(
                            index,
                            InkWell(
                                onTap: () {
                                  carouselController.jumpToPage(index);
                                  setState(() {
                                    activeIndex = index;

                                  });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        border: index == activeIndex ? Border.all(color: MyColors.accentColor) : null
                                    ),
                                    child: Image.file(e.croppedImage,
                                      fit: BoxFit.contain,
                                      alignment: Alignment.center,
                                      width: SizeConfig.width / 6,
                                      height: SizeConfig.width / 6,),
                                  ),
                                ))))
                            .values
                            .toList(),
                      ),
                    ),
                  ],
                ),
              );
            }
            return Center(child: CircularProgressIndicator(),);
          },
        ),
      ),
    );
  }
}
