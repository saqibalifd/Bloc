import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testbloc/bloc/image_picker/image_picker_bloc.dart';
import 'package:testbloc/bloc/image_picker/image_picker_event.dart';
import 'package:testbloc/bloc/image_picker/image_picker_state.dart';

class ImagePickerScreen extends StatelessWidget {
  const ImagePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text(
          'Image Picker example',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            BlocBuilder<ImagePickerBloc, ImagePickerState>(
              builder: (context, state) {
                if (state.file == null) {
                  return Icon(Icons.image_not_supported, size: 100);
                }

                return Image.file(File(state.file!.path.toString()));
              },
            ),
            SizedBox(height: 50),
            BlocBuilder<ImagePickerBloc, ImagePickerState>(
              builder: (context, state) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<ImagePickerBloc>().add(
                          PickImagerFromCamera(),
                        );
                      },
                      icon: Icon(Icons.camera, size: 50),
                    ),
                    SizedBox(width: 20),
                    IconButton(
                      onPressed: () {
                        context.read<ImagePickerBloc>().add(
                          PickImageFromGallery(),
                        );
                      },
                      icon: Icon(Icons.file_copy, size: 50),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
