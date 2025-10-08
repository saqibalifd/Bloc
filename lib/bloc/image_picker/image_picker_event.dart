import 'package:equatable/equatable.dart';

abstract class ImagePickerEvent extends Equatable {
  const ImagePickerEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class PickImageFromGallery extends ImagePickerEvent {}

class PickImagerFromCamera extends ImagePickerEvent {}
