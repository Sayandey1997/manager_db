// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:website_builder/features/editor/repositories/editor_repo.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/choose_template/choose_template_bloc/choose_template_event.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/choose_template/choose_template_bloc/choose_template_state.dart';
//
// class ChooseTemplateBloc extends Bloc<ChooseTemplateEvent, ChooseTemplateState> {
//   final EditorRepo? _projectRepo;
//
//   ChooseTemplateBloc(this._projectRepo) : super(ChooseTemplateState()) {
//     on<FetchTemplateDataEvent>((event, emit) async {
//       emit(state.copyWith(isLoading: true));
//       try {
//         var data = await _projectRepo?.getProjects();
//         if (data!.status == "Success") {
//           final items = data.project;
//
//           emit(state.copyWith(
//               items: items, isLoading: false));
//           print('items: ${items?.length}');
//         } else {
//           emit(TemplateErrorState(data.msg!));
//         }
//       } catch (e) {
//         emit(TemplateErrorState("error: $e"));
//       }
//     });
//     on<SearchTemplate>((event, emit) async {
//       emit(state.copyWith(searchQuery: event.searchQuery));
//     });
//   }
//
// }
//
