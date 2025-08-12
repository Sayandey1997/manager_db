import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace_team/team_repo.dart';
import 'team_event.dart';
import 'team_state.dart';

class TeamBloc extends Bloc<TeamEvent, TeamState> {
  final TeamRepository repository;
  TeamBloc({required this.repository}) : super(TeamInitial()) {
    on<FetchTeamMembers>(_onFetchTeamMembers);
    on<RemoveTeamMember>(_onRemoveTeamMember);
  }

  void _onFetchTeamMembers(FetchTeamMembers event, Emitter<TeamState> emit) async {
    emit(TeamLoading());
    try {
      final teamList = await repository.fetchTeamMembers();
      emit(TeamLoaded(teamList));
    } catch (e) {
      emit(TeamError(e.toString()));
    }
  }

  void _onRemoveTeamMember(RemoveTeamMember event, Emitter<TeamState> emit) async {
    emit(TeamLoading());
    try {
      await repository.removeTeamMember(event.memberId, event.projectAccess);
       final updatedList = await repository.fetchTeamMembers();
      emit(TeamLoaded(updatedList));
    } catch (e) {
      if(e.toString() == 'Exception: Same Id cannot be removed.'){
        emit(TeamError('Cannot delete project you own.'));
      }
      else{
      emit(TeamError(e.toString()));
      }
    }
  }
}

