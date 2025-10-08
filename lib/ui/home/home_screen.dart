import 'dart:math';

import 'package:flutter/material.dart';
import 'package:testbloc/ui/counter/counter_screen.dart';
import 'package:testbloc/ui/favourite/favourite_screen.dart';
import 'package:testbloc/ui/image_picker/image_picker_screen.dart';
import 'package:testbloc/ui/slider/slider_screen.dart';
import 'package:testbloc/ui/switch/switch_screen.dart';
import 'package:testbloc/ui/todo_app/todo_app.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTileWidget(
            title: 'Counter Example',
            subtitle: 'Simple Counter App example',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CounterScreen()),
              );
            },
          ),
          ListTileWidget(
            title: 'Switch Example',
            subtitle: 'A switch button which turn on and off notifiction',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SwitchScreen()),
            ),
          ),
          ListTileWidget(
            title: 'Slider Example',
            subtitle: 'Slider will change the opacity of container color',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SliderScreen()),
            ),
          ),
          ListTileWidget(
            title: 'Image Picker Example',
            subtitle: 'Pick image from gallery or camera and show',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ImagePickerScreen()),
            ),
          ),
          ListTileWidget(
            title: 'TODO APP',
            subtitle: 'CRUD Operation on list ',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TodoApp()),
            ),
          ),
          ListTileWidget(
            title: 'Favourite APP',
            subtitle: 'Adding items into favourite and deleting',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FavouriteScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class ListTileWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  const ListTileWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  Color getRandomDimColor() {
    final Random random = Random();

    final h = random.nextDouble() * 360;
    const s = 0.3;
    const l = 0.35;

    return HSLColor.fromAHSL(1.0, h, s, l).toColor();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: getRandomDimColor(),
        child: ListTile(
          onTap: onTap,
          title: Text(title, style: TextStyle(color: Colors.white)),
          subtitle: Text(subtitle ?? '', style: TextStyle(color: Colors.grey)),
          trailing: Icon(Icons.arrow_circle_right, color: Colors.white),
        ),
      ),
    );
  }
}
