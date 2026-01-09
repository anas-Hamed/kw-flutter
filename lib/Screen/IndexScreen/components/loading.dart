import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Shimmer.fromColors(child: Container(
              width: SizeConfig.width,
              height: SizeConfig.width * 4/10,
              decoration: BoxDecoration(
                color: Colors.white
              ),
            ), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
          ),
          SizedBox(height: 20,),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Shimmer.fromColors(child: Container(
                width: SizeConfig.width / 1.2,
                height: 65,
                decoration: BoxDecoration(
                  color: Colors.white
                ),
              ), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Shimmer.fromColors(child: Container(
              width: SizeConfig.width,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.white
              ),
            ), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
          ),
          SizedBox(height: 20,),


          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Shimmer.fromColors(child: Container(width: SizeConfig.width / 4,height: SizeConfig.width / 4,decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(100)
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Shimmer.fromColors(child: Container(width: 80,height: 10,decoration: BoxDecoration(
                        color: Colors.grey,
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    )
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Shimmer.fromColors(child: Container(width: SizeConfig.width / 4,height: SizeConfig.width / 4,decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(100)
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Shimmer.fromColors(child: Container(width: 80,height: 10,decoration: BoxDecoration(
                        color: Colors.grey,
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    )
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Shimmer.fromColors(child: Container(width: SizeConfig.width / 4,height: SizeConfig.width / 4,decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(100)
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Shimmer.fromColors(child: Container(width: 80,height: 10,decoration: BoxDecoration(
                        color: Colors.grey,
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    )
                  ],
                ),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Shimmer.fromColors(child: Container(width: SizeConfig.width / 4,height: SizeConfig.width / 4,decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(100)
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Shimmer.fromColors(child: Container(width: 80,height: 10,decoration: BoxDecoration(
                        color: Colors.grey,
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    )
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Shimmer.fromColors(child: Container(width: SizeConfig.width / 4,height: SizeConfig.width / 4,decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(100)
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Shimmer.fromColors(child: Container(width: 80,height: 10,decoration: BoxDecoration(
                        color: Colors.grey,
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    )
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Shimmer.fromColors(child: Container(width: SizeConfig.width / 4,height: SizeConfig.width / 4,decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(100)
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Shimmer.fromColors(child: Container(width: 80,height: 10,decoration: BoxDecoration(
                        color: Colors.grey,
                      ),), baseColor: Colors.grey[200]!, highlightColor: Colors.grey[300]!),
                    )
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
