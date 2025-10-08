import 'package:equatable/equatable.dart';

class TodoAppState extends Equatable {
  final List<String> list;

  const TodoAppState({this.list = const []});

  TodoAppState copyWith({List<String>? list}) {
    return TodoAppState(list: list ?? this.list);
  }

  @override
  List<Object?> get props => [list];
}
