import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testbloc/bloc/slider/slider_bloc.dart';
import 'package:testbloc/bloc/slider/slider_event.dart';
import 'package:testbloc/bloc/slider/slider_state.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text('Slider Example', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BlocBuilder<SliderBloc, SliderState>(
            builder: (context, state) {
              return Container(
                height: 200,
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: state.value),
                ),
              );
            },
          ),

          SizedBox(height: 10),

          BlocBuilder<SliderBloc, SliderState>(
            builder: (context, state) {
              return Slider(
                value: state.value,
                onChanged: (value) {
                  context.read<SliderBloc>().add(
                    IncreaseOrDecreaseSlider(value),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
