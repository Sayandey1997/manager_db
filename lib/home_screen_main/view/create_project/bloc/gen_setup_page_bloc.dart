import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/data/model/general_setup_model.dart';
import 'package:kuick_diagram/home_screen_main/models/platform_type_data_model.dart';
import 'package:kuick_diagram/home_screen_main/models/prfLangType_datamodel.dart';
import 'package:kuick_diagram/home_screen_main/models/project_setup_type.dart';
import '../../project_head_info/project_head_info_bloc/setup_project_repo.dart';
import '../add_project_repo.dart';

part 'gen_setup_page_event.dart';
part 'gen_setup_page_state.dart';

class GenSetupPageBloc extends Bloc<GenSetupPageEvent, GenSetupPageState> {
  GenSetupPageBloc() : super(GenSetupPageInitial()) {
    on<GenSetupPageEvent>((event, emit) {});

    on<FetchGenSetUpDataEvent>(_fetchGenSetupDataEvent);
  }

  Future<void> _fetchGenSetupDataEvent(
    FetchGenSetUpDataEvent event,
    Emitter<GenSetupPageState> emit,
  ) async {
    emit(GeneSetupLoading());
    try {
      List<String> projectPrfLangList = [];
      List<String> projectSetupTypeList = [];
      List<PlatformTypeData>? finalPlatformData;

      final langDataMap = await SetupProjectRepo().fetchPrefLang();
      Map<String, dynamic>? datall = await SetupProjectRepo().fetchPrefGoal();
      Map<String, dynamic>? platformData = await SetupProjectRepo().fetchPlatformType();
       final data = await ProjectRepo().fetchGeneralSetupData(event.projectId);

      final langDataModel = ProjectPrfLangDataModel.fromMap(langDataMap ?? {});
      if (langDataModel.status?.toLowerCase() == "success" && !checkEmpty(langDataModel.data)) {
        projectPrfLangList = langDataModel.data?.map((lang) => lang.lang ?? "").toList() ?? [];
      }

      ProjectSetupTypeDataModel? finalData = ProjectSetupTypeDataModel.fromMap(datall ?? {});
      if (finalData.status.toString().toLowerCase() == "success") {
        if (!checkEmpty(finalData.data)) {
          for (Datum item in finalData.data ?? []) {
            projectSetupTypeList.add(item.type ?? "");
          }
        }

        ProjectPlatformTypeDataModel? platformDataModel = ProjectPlatformTypeDataModel.fromMap(platformData ?? {});

        if (platformDataModel.status.toString().toLowerCase() == "success") {
          finalPlatformData = platformDataModel.data;
        }
      }

      emit(GenSetupPageLoaded(data, projectPrfLangList, projectSetupTypeList, finalPlatformData));
    } catch (e) {
      emit(GeneralSetupError('Failed to fetch data'));
      // emit(GeneralSetupError('Failed to fetch setup data'));
    }
  }
}
