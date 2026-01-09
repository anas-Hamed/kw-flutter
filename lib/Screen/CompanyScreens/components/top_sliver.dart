import 'package:explorer_app/Components/company_favorite_button.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:flutter/services.dart';

class TopSliver extends StatefulWidget {
  final Company company;

  const TopSliver({Key? key, required this.company}) : super(key: key);

  @override
  _TopSliverState createState() => _TopSliverState();
}

class _TopSliverState extends State<TopSliver> {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      actions: [CompanyFavoriteButton(company: widget.company)],
      leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: 25,
          ),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop(widget.company);
            } else {
              Navigator.of(context).pushReplacementNamed('/home');
            }
          }),
      expandedHeight: (SizeConfig.width - 35),
      flexibleSpace: FlexibleSpaceBar(
        background: Image.network(widget.company.image),
      ),
    );
  }
}
