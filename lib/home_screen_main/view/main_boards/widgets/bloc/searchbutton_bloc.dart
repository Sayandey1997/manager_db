import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'searchbutton_event.dart';
part 'searchbutton_state.dart';

class SearchbuttonBloc extends Bloc<SearchbuttonEvent, SearchbuttonState> {
  SearchbuttonBloc() : super(SearchbuttonInitial()) {
    on<ClearSearchButtonEvent>(_clearSearchButtonEvent);
  }

  Future<void> _clearSearchButtonEvent(ClearSearchButtonEvent event, Emitter<SearchbuttonState> emit) async{
    
    emit(ClearSearchButton(event.trigger));
  }
}
