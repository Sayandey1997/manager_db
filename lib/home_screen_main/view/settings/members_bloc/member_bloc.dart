import 'package:bloc/bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_repo.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_state.dart';

class MembersBloc extends Bloc<MembersEvent, MembersState> {
  final MembersRepository repository;
  MembersBloc(this.repository) : super(MembersInitial()) {
    on<FetchMembers>(_onFetchMembers);
    on<RemoveMember>(_onRemoveMember);
  }

  Future<void> _onFetchMembers(
      FetchMembers event,
      Emitter<MembersState> emit,
      ) async {
    emit(MembersLoading());
    //  EasyLoading.show();   
    try {
      final response = await repository.fetchMembers(
        workspaceId: event.workspaceId,
        projectId: event.projectId,
      );
      // EasyLoading.dismiss();
      emit(MembersLoadSuccess(response));
    } catch (e) {
      emit(MembersError(e.toString()));
    }
  }

  Future<void> _onRemoveMember(
      RemoveMember event,
      Emitter<MembersState> emit,
      ) async {
    try {
      bool result = await repository.removeMember(
        cmsWorkspaceId: event.workSpaceId,
        cmsProjectId: event.projectId,
        accessUserLoginId: event.loginUserId,
      );
      /* Previous code
       if (state is MembersLoadSuccess) {
        final currentState = state as MembersLoadSuccess;
        final updatedMembers = currentState.response.members
            .where((member) => member.id != event.loginUserId)
            .toList();

        emit(MembersLoadSuccess(
          MembersResponse(
            success: true,
            members: updatedMembers,
            message: 'Member removed successfully',
          ),
        )
        );
      } */
     if(result){
      add(FetchMembers(workspaceId: event.workSpaceId, projectId: event.projectId));
     }
    } catch (e) {
      emit(MembersError(e.toString()));
      // Optionally re-emit the current state to maintain UI consistency
      if (state is MembersLoadSuccess) {
        emit(state);
      }
    }
  }



}