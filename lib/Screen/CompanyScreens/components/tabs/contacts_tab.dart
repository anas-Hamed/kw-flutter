import 'package:explorer_app/Models/CompanyRequest.dart';
import 'package:flutter/material.dart';
import '../../../../Components/my_text_field.dart';
import '../../../../Helpers/my_colors.dart';
import '../../../AuthScreens/RegisterScreen/register_screen.dart';
import 'package:easy_localization/easy_localization.dart' as L;

class ContactsTab extends StatefulWidget {
  final Function(int) onNext;
  final Map validation;

  final CompanyRequest companyRequest;

  const ContactsTab(
      {Key? key,
      required this.onNext,
      required this.validation,
      required this.companyRequest})
      : super(key: key);

  @override
  State<ContactsTab> createState() => _ContactsTabState();
}

class _ContactsTabState extends State<ContactsTab> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: "contacts",
        onPressed: () {
          widget.onNext(2);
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
                height: 16,
              ),
              MyTextField(
                required: true,
                initialValue: widget.companyRequest.phone,
                onChange: (value) {
                  widget.companyRequest.phone = value;
                },
                textDirection: TextDirection.ltr,
                type: TextInputType.phone,
                label: 'phone'.tr(),
                error: widget.validation['phone'],
              ),
              MyTextField(
                initialValue: widget.companyRequest.whatsapp,
                textDirection: TextDirection.ltr,
                type: TextInputType.phone,
                onChange: (value) {
                  widget.companyRequest.whatsapp = value;
                },
                label: 'whatsapp'.tr(),
                error: widget.validation['whatsapp'],
              ),
              MyTextField(
                initialValue:
                    widget.companyRequest.email,
                label: 'email'.tr(),
                error: widget.validation['email'],
                type: TextInputType.emailAddress,
                onChange: (value) {
                  widget.companyRequest.email = value;
                },
              ),
              MyTextField(
                initialValue:
                    widget.companyRequest.website,
                label: 'website'.tr(),
                error: widget.validation['website'],
                onChange: (value) {
                  widget.companyRequest.website = value;
                },
              ),
              MyTextField(
                initialValue:
                    widget.companyRequest.twitter,
                label: 'twitter'.tr(),
                error: widget.validation['twitter'],
                hint: 'paste_full_link'.tr(),
                type: TextInputType.url,
                onChange: (value) {
                  widget.companyRequest.twitter = value;
                },
              ),
              MyTextField(
                initialValue:
                    widget.companyRequest.instagram,
                label: 'instagram'.tr(),
                hint: 'paste_full_link'.tr(),
                error: widget.validation['instagram'],
                type: TextInputType.url,
                onChange: (value) {
                  widget.companyRequest.instagram = value;
                },
              ),
              MyTextField(
                initialValue:
                    widget.companyRequest.facebook,
                label: 'facebook'.tr(),
                hint: 'paste_full_link'.tr(),
                error: widget.validation['facebook'],
                type: TextInputType.url,
                onChange: (value) {
                  widget.companyRequest.facebook = value;
                },
              ),
              MyTextField(
                initialValue:
                    widget.companyRequest.snapchat,
                label: 'snapchat'.tr(),
                hint: 'paste_full_link'.tr(),
                error: widget.validation['snapchat'],
                type: TextInputType.url,
                onChange: (value) {
                  widget.companyRequest.snapchat = value;
                },
              ),
              MyTextField(
                initialValue:
                    widget.companyRequest.linkedin,
                label: 'linkedin'.tr(),
                hint: 'paste_full_link'.tr(),
                error: widget.validation['linkedin'],
                type: TextInputType.url,
                onChange: (value) {
                  widget.companyRequest.linkedin = value;
                },
              ),
              SizedBox(
                height: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
