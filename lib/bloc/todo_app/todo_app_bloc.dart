import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testbloc/bloc/todo_app/todo_app_event.dart';
import 'package:testbloc/bloc/todo_app/todo_app_state.dart';

class TodoAppBloc extends Bloc<TodoAppEvent, TodoAppState> {
  final List<String> todosList = [];

  TodoAppBloc() : super(TodoAppState()) {
    on<AddTodo>(_addTodo);
    on<DeleteTodo>(_deleteTodo);

    on<UpdateTodo>(_updateTodo);
  }

  void _addTodo(AddTodo event, Emitter<TodoAppState> emit) async {
    todosList.add(event.task);
    emit(state.copyWith(list: List.from(todosList)));
  }

  void _deleteTodo(DeleteTodo event, Emitter<TodoAppState> emit) async {
    todosList.remove(event.task);
    emit(state.copyWith(list: List.from(todosList)));
  }

  void _updateTodo(UpdateTodo event, Emitter<TodoAppState> emit) async {}
}
