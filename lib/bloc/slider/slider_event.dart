import 'package:equatable/equatable.dart';

abstract class SliderEvent extends Equatable {
  const SliderEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class IncreaseOrDecreaseSlider extends SliderEvent {
  final double value;
  const IncreaseOrDecreaseSlider(this.value);
}
