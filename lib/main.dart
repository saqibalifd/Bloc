import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testbloc/bloc/counter/counter_bloc.dart';
import 'package:testbloc/bloc/favourite_app/favourite_bloc.dart';
import 'package:testbloc/bloc/image_picker/image_picker_bloc.dart';
import 'package:testbloc/bloc/slider/slider_bloc.dart';
import 'package:testbloc/bloc/switch/switch_bloc.dart';
import 'package:testbloc/bloc/todo_app/todo_app_bloc.dart';
import 'package:testbloc/repository/favourite_repository.dart';
import 'package:testbloc/ui/home/home_screen.dart';
import 'package:testbloc/utils/image_picker_utils.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CounterBloc()),
        BlocProvider(create: (context) => SwitchBloc()),
        BlocProvider(create: (context) => SliderBloc()),
        BlocProvider(create: (context) => ImagePickerBloc(ImagePickerUtils())),
        BlocProvider(create: (context) => TodoAppBloc()),
        BlocProvider(create: (context) => FavouriteBloc(FavouriteRepository())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: HomeScreen(),
      ),
    );
  }
}
