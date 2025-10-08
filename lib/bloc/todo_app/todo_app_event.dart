import 'package:equatable/equatable.dart';

abstract class TodoAppEvent extends Equatable {
  const TodoAppEvent();
}

class AddTodo extends TodoAppEvent {
  final String task;
  AddTodo({required this.task});
  @override
  // TODO: implement props
  List<Object?> get props => [task];
}

class DeleteTodo extends TodoAppEvent {
  final Object task;
  const DeleteTodo({required this.task});
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class UpdateTodo extends TodoAppEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
