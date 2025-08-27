import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'commonheader_event.dart';
part 'commonheader_state.dart';

class CommonheaderBloc extends Bloc<CommonheaderEvent, CommonheaderState> {
  CommonheaderBloc() : super(const CommonheaderInitial(headerText: '')) {
    on<UpdateHeaderText>((event, emit) {
      emit(CommonheaderUpdated(headerText: event.newHeaderText));
    });
  }
}