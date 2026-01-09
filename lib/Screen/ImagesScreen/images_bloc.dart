import 'dart:async';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:explorer_app/Helpers/cropable_image.dart';
import 'package:explorer_app/Helpers/utils.dart';

class ImageLoading extends BaseState{}
class ImagesBloc extends BaseBloc<BaseEvent, BaseState> {
  ImagesBloc() : super(LoadingData()){
    on<Load>((event, emit) async {
      emit(LoadingData()) ;
      var data = await Utils.pickMultiImages();
      for(var image in data){
        emit(ImageLoading()) ;
        CropableImage? finalImage  = await Utils.autCropImage(image);
        emit(Loaded(finalImage)) ;
      }
    });
  }


}
