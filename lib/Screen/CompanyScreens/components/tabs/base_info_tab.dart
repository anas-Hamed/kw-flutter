import 'dart:io';
import 'package:explorer_app/Models/CompanyRequest.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/categories_row.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/logo_image_setter.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/tags_input.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/work_time_edit.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import '../../../../Components/my_text_field.dart';
import '../../../../Helpers/my_colors.dart';

class BaseInfoTab extends StatefulWidget {
  final Function(int) onNext;
  final Map validation;
  final CompanyRequest companyRequest;
  final bool editParentCategory;
  BaseInfoTab({Key? key, required this.onNext, required this.validation, required this.companyRequest, this.editParentCategory = true})
      : super(key: key);

  @override
  State<BaseInfoTab> createState() => _BaseInfoTabState();
}

class _BaseInfoTabState extends State<BaseInfoTab> {

  int? mainCategoryId;
  int? categoryId;
  List<String>? tags = [];
  File? image;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: "base_info",
        onPressed: () {
          widget.onNext(1);
        },
        elevation: 0,
        backgroundColor: MyColors.primaryColor,
        foregroundColor: Colors.white,
        child: Icon(Icons.navigate_next_sharp),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 24,
              ),
              Text('logo'.tr()),
              SizedBox(
                height: 8,
              ),
              LogoImageSetter(
                image: image,
                error: widget.validation['image'],
                onSetImage: (file) {
                  setState(() {
                    image = file;
                    widget.companyRequest.image = file;
                  });
                },
                comingImage: widget.companyRequest.comingImage,
              ),
              SizedBox(height: 18),
              MyTextField(
                initialValue: widget.companyRequest.arName,
                  onChange: (value) {
                    widget.companyRequest.arName = value;
                  },
                  required: true,
                  label: 'arabic_name'.tr(),
                  error: widget.validation['ar_name'],

              ),
              MyTextField(
                  initialValue: widget.companyRequest.enName ,
                  onChange: (value) {
                    widget.companyRequest.enName = value;
                  },
                  required: true,
                  label: 'english_name'.tr(),
                  error: widget.validation['en_name']),
              CategoriesRow(validation: widget.validation,companyRequest:widget.companyRequest,edit: widget.editParentCategory),

              TagsInput(
                onTag: (tag) {
                  widget.companyRequest.tags.add(tag);

                },
                onDelete: (tag) {
                  widget.companyRequest.tags.remove(tag);
                },
                tags: widget.companyRequest.tags,
              ),
              MyTextField(
                  initialValue:widget.companyRequest.about ,
                  onChange: (value) {
                    widget.companyRequest.about = value;
                  },
                  minLines: 4,
                  maxLines: 9,
                  error: widget.validation['about'],
                  label: 'about_company'.tr(),
                  hint: 'about_company_description'.tr()),
              WorkTimeEdit(
                days: widget.companyRequest.workTimes,
              ),
              SizedBox(
                height: 64,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
