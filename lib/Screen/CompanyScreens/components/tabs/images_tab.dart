import 'package:explorer_app/Helpers/cropable_image.dart';
import 'package:explorer_app/Models/CompanyRequest.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import '../../../../Components/multi_image_cropper.dart';
import '../../../../Helpers/my_colors.dart';
import './Bloc/images_tab_bloc.dart';

class ImagesTab extends StatefulWidget {
  final Function(int) onNext;
  final Map validation;

  final CompanyRequest companyRequest;
  const ImagesTab({Key? key, required this.onNext,required this.validation,required this.companyRequest}) : super(key: key);

  @override
  _ImagesTabState createState() => _ImagesTabState();
}

class _ImagesTabState extends BlocWidget<ImagesTab, ImagesTabBloc> {
  List<CropableImage> images = [];
  @override
  void initState() {
    bloc = ImagesTabBloc();
    // bloc.add(Load({}));
    super.initState();
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(

          heroTag: "images",
          onPressed: () {
          widget.onNext(3);
        },
          elevation: 0,
          backgroundColor: MyColors.primaryColor,
          foregroundColor: Colors.white,
          child: Icon(Icons.navigate_next_sharp),),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: MultiImageCropper(
            validation: validation,
            onImagesChanged: (result) {
              setState(() {
                images.addAll(result);
                widget.companyRequest.images = images.map((e) => e.croppedImage).toList();
              });
            },
            onRemoveImage: (image, index) {
              setState(() {
                widget.companyRequest.images.remove(image);
                images.remove(image);
                widget.companyRequest.images = images.map((e) => e.croppedImage).toList();
                validation.remove('images.$index');
                setState(() {

                });
              });
            },
            onRemoveOldImage: (image,index){
              setState(() {
                widget.companyRequest.imagesToDelete.add(image.id);
                widget.companyRequest.comingImages.remove(image);
              });
            },
            images: images,
            oldImages: widget.companyRequest.comingImages,
          ),
        ));
  }


  @override
  Widget? loadingWidget()  => null;
}