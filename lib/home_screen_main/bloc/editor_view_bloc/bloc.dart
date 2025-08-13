
import 'package:flutter_bloc/flutter_bloc.dart';

import 'event.dart';
import 'state.dart';

class EditorViewBloc extends Bloc<EditorViewEvent, EditorViewState> {
  EditorViewBloc() : super(const EditorViewState()) {
    on<UpdateEditorViewEvent>(_onUpdateEditorViewEvent);
  }

  void _onUpdateEditorViewEvent(
    UpdateEditorViewEvent event,
    Emitter<EditorViewState> emit,
  ) {
    emit(state.copyWith(
      selectedParentOption: event.selectedParentOption,
      selectedChildOption: event.selectedChildOption,
    ));
  }
}