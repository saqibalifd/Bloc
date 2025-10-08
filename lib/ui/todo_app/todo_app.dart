import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testbloc/bloc/todo_app/todo_app_bloc.dart';
import 'package:testbloc/bloc/todo_app/todo_app_event.dart';
import 'package:testbloc/bloc/todo_app/todo_app_state.dart';

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text('Todo App', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: BlocBuilder<TodoAppBloc, TodoAppState>(
        builder: (context, state) {
          if (state.list.isEmpty) {
            return Center(child: Text('Todo List is Empty'));
          }
          if (state.list.isNotEmpty) {
            return ListView.builder(
              itemCount: state.list.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(state.list[index]),
                    subtitle: Text('this is subtitle of this todo app'),
                    trailing: IconButton(
                      onPressed: () {
                        context.read<TodoAppBloc>().add(
                          DeleteTodo(task: state.list[index]),
                        );
                      },
                      icon: Icon(Icons.delete, size: 30, color: Colors.red),
                    ),
                  ),
                );
              },
            );
          }
          return Center(child: Text('Something went wrong'));
        },
      ),
      floatingActionButton: BlocBuilder<TodoAppBloc, TodoAppState>(
        builder: (context, state) {
          return FloatingActionButton(
            onPressed: () {
              context.read<TodoAppBloc>().add(AddTodo(task: 'hello'));
            },
            child: Icon(Icons.add),
          );
        },
      ),
    );
  }
}
