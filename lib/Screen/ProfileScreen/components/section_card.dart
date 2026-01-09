import 'package:bloc_stuff/Helpers/base_helper.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
class SectionCard extends StatelessWidget {
  final String title;
  final Widget? extra;
  final String? description;
  final Widget? widget;
  final Function? onTapped;
  final Color? color;


  const SectionCard(
      {Key? key,
        required this.title,
         this.description,
         this.widget, this.onTapped, this.color, this.extra})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SizeConfig.width,
      child: Card(
        elevation: 0,
        child: InkWell(
          onTap: () {
            if(widget != null) Navigator.of(context).push(BaseHelper.createRoute(widget!));
            else if(onTapped != null) onTapped!();
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: description != null ? const EdgeInsets.all(0):const EdgeInsets.symmetric(vertical: (  8.0)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("$title",
                                  style: TextStyle(
                                      color: color ?? Colors.black,
                                      fontSize: 18)),
                              if(extra != null) Padding(padding: EdgeInsets.all(4),child: extra!,)
                            ],
                          ),
                        ),
                        if(description != null)Text(
                          "$description",
                          style:
                          TextStyle(fontSize: 13, color: Colors.grey[700]),
                        ),
                      ],
                    )
                  ],
                ),
                Transform.scale(
                    scale: -1,
                    child: Icon(Icons.arrow_back_ios,
                        size: 18, color: Colors.grey[600]))
              ],
            ),
          ),
        ),
      ),
    );
  }
}