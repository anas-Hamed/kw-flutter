import 'package:flutter/material.dart';
class RateWidget extends StatelessWidget {
  const RateWidget(this.averageRate,{
    Key? key,
  }) : super(key: key);

  final dynamic averageRate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child:  Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '$averageRate',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(
            width: 2,
          ),
          Column(
            children: [
              Icon(
                Icons.star,
                color: Colors.yellow,
                size: 18,
              ),
              SizedBox(
                height: 4,
              )
            ],
          )
        ],
      ),
    );
  }
}