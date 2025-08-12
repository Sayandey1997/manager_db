import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/account_setting/model/notification_model.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/account_setting/repo/notification_repo.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc() : super(NotificationInitial()) {
    on<NotificationEvent>((event, emit) {    });
    on<GetNotificationEvent>(_getNotificationEvent);
  }

  Future<void>_getNotificationEvent(GetNotificationEvent event, Emitter<NotificationState> emit)async{
    NotificationRepo repository = NotificationRepo();
    
    emit(NotificationLoading());
  

    try{
      final response = await repository.fetchNotification();
      if(response.status ==  "success"){
        emit(GetNotificationState(response.data));
      }
      else{
        emit(NotificationErrorState('Failed to fetch notification'));
      }
    }
    catch(e){
      emit(NotificationErrorState('$e'));
    }

  }
}
