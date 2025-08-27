import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../model/user_log_model.dart';
import '../repositories/user_log_repo.dart';

part 'user_log_event.dart';
part 'user_log_state.dart';

class UserLogBloc extends Bloc<UserLogEvent, UserLogState> {
  UserLogBloc() : super(UserLogInitial()) {
    on<UserLogEvent>((event, emit) {});
    on<FetchUserLogEvent>(_fetchUserLogEvent);
  }

  Future<void> _fetchUserLogEvent(FetchUserLogEvent event, Emitter<UserLogState> emit)async{
     UserLogRepo repository = UserLogRepo();
    
    emit(UserLogLoading());

    try{
      final response = await repository.fetchUserLogData();
      if(response.status ==  "success"){
        emit(UserLogDataLoaded(response.data));
      }
      else{
        emit(UserLogError('Failed to fetch notification'));
      }
    }
    catch(e){
      emit(UserLogError('$e'));
    }
  }
}
