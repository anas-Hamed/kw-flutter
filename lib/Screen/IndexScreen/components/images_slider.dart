import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:explorer_app/Models/ImageItem.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:explorer_app/Helpers/my_colors.dart';

class ImagesSlider extends StatelessWidget {
  final List<ImageItem>? images;

  const ImagesSlider(this.images, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (images!.length > 0) {
      return Column(
        children: [
          SizedBox(
            height: 8,
          ),
          CarouselSlider.builder(
              itemCount: images?.length,
              itemBuilder: (BuildContext context, i, realIndex) {
                ImageItem? image = images?[i];
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: MyColors.primaryColor,
                      image: DecorationImage(
                          image: CachedNetworkImageProvider("${image!.path}",cacheManager: BaseHelper.cacheManager),
                          fit: BoxFit.fill),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                );
              },
              options: CarouselOptions(
                  aspectRatio: 10 / 3,
                  viewportFraction: 1,
                  autoPlayAnimationDuration: Duration(seconds: 1),
                  enlargeCenterPage: true,
                  autoPlay: true,
                  enableInfiniteScroll: images!.length > 1)),
        ],
      );
    }

    return SizedBox();
  }
}
