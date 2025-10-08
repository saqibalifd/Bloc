import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:testbloc/bloc/image_picker/image_picker_event.dart';
import 'package:testbloc/bloc/image_picker/image_picker_state.dart';
import 'package:testbloc/utils/image_picker_utils.dart';

class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {
  final ImagePickerUtils imagePickerUtils;

  ImagePickerBloc(this.imagePickerUtils) : super(ImagePickerState()) {
    on<PickImageFromGallery>(_pickImageFromGallery);
    on<PickImagerFromCamera>(_pickImageFromCamera);
  }

  void _pickImageFromGallery(
    PickImageFromGallery event,
    Emitter<ImagePickerState> emit,
  ) async {
    XFile? file = await imagePickerUtils.pickImageFromGallery();
    emit(state.copyWith(file: file));
  }

  void _pickImageFromCamera(
    PickImagerFromCamera event,
    Emitter<ImagePickerState> emit,
  ) async {
    XFile? file = await imagePickerUtils.pickImageFromCamera();
    emit(state.copyWith(file: file));
  }
}
