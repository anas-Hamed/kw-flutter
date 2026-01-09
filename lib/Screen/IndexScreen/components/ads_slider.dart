import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Ad.dart';
import 'package:url_launcher/url_launcher.dart';

class AdsSlider extends StatelessWidget {
  final List<Ad>? _ads;

  const AdsSlider(this._ads, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (_ads!.length > 0) {
      return CarouselSlider.builder(
          itemCount: _ads?.length,
          itemBuilder: (BuildContext context, i, realIndex) {
            Ad? ad = _ads?[i];
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: InkWell(
                onTap: () async => {
                  if (ad!.relatedType == 'App\\Models\\Product' &&
                      ad.relatedId != null)
                    {

                    }
                  else if (ad.relatedType == 'App\\Models\\Category' &&
                      ad.relatedId != null)
                    {

                    }
                  else if (ad.link != null )
                    {
                      if(await canLaunch(ad.link!)) await launch(ad.link!)
                      else print('no')
                    }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: MyColors.primaryColor,
                    image: DecorationImage(
                        image: CachedNetworkImageProvider("${ad!.image}",cacheManager: BaseHelper.cacheManager),
                        fit: BoxFit.fill),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            );
          },
          options: CarouselOptions(
              aspectRatio: 10 / 4,
              viewportFraction: 1,
              autoPlayAnimationDuration: Duration(seconds: 1),
              enlargeCenterPage: true,
              autoPlay: true,
              enableInfiniteScroll: _ads!.length > 1));
    }

    return SizedBox();
  }
}
