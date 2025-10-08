import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:testbloc/bloc/switch/switch_bloc.dart';
import 'package:testbloc/bloc/switch/switch_event.dart';
import 'package:testbloc/bloc/switch/switch_state.dart';

class SwitchScreen extends StatefulWidget {
  const SwitchScreen({super.key});

  @override
  State<SwitchScreen> createState() => _SwitchScreenState();
}

class _SwitchScreenState extends State<SwitchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text('Switch Example', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Notification', style: TextStyle(fontSize: 30)),
              BlocBuilder<SwitchBloc, SwitchState>(
                builder: (context, state) => Switch(
                  value: state.value,
                  onChanged: (value) {
                    context.read<SwitchBloc>().add(
                      EnableOrDisableNotification(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
