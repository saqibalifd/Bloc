import 'package:equatable/equatable.dart';

class SwitchState extends Equatable {
  final bool value;

  const SwitchState({this.value = false});

  SwitchState copyWith({bool? value}) {
    return SwitchState(value: value ?? this.value);
  }

  @override
  List<Object?> get props => [value];
}
