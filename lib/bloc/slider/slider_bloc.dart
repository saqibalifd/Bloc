import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testbloc/bloc/slider/slider_event.dart';
import 'package:testbloc/bloc/slider/slider_state.dart';

class SliderBloc extends Bloc<SliderEvent, SliderState> {
  SliderBloc() : super(SliderState()) {
    on<IncreaseOrDecreaseSlider>(_increaseOrDecreaseSlider);
  }

  void _increaseOrDecreaseSlider(
    IncreaseOrDecreaseSlider event,
    Emitter<SliderState> emit,
  ) {
    emit(state.copyWith(value: event.value));
  }
}
