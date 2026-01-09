import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';

class TagsRow extends StatelessWidget {
  final Company company;

  const TagsRow({Key? key, required this.company}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (company.tags.length > 0)
        ? Column(
            children: [
              SizedBox(
                height: 8,
              ),
              Row(
                children: company.tags
                    .map((e) => Card(
                          elevation: 0,
                          color: MyColors.accentColor.withOpacity(.6),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 2),
                            child: Text('#$e'),
                          ),
                        ))
                    .toList(),
              ),
            ],
          )
        : Center();
  }
}
