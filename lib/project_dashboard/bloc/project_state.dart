import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browser_sort_key_list.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/model/NewDashboardSearchDataModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_dropdown_value.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/database_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/hover_arrow_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_database_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/path_relationShip_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/position_dot_type_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/selection_arrow_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';

class ProjectState extends Equatable {
  const ProjectState({
    this.connectLoading= false,
    this.connectionList= const [],
    this.connectionSaveLoading=false,
    this.connectionDeleteLoading=false,
    this.connectionTestLoading=false,
    this.connectionTestErrorLoading=false,
  });

  final bool? connectLoading;
  final List<ConnectionData> connectionList;
  final bool? connectionSaveLoading;
  final bool? connectionDeleteLoading;
  final bool? connectionTestLoading;
  final bool? connectionTestErrorLoading;



  ProjectState copyWith(
      {
        bool? connectLoading,
        List<ConnectionData>? connectionList,
        bool? connectionSaveLoading,
        bool? connectionDeleteLoading,
        bool? connectionTestLoading,
        bool? connectionTestErrorLoading
      }
      ) =>
      ProjectState(
        connectLoading: connectLoading ?? this.connectLoading,
        connectionList: connectionList ?? this.connectionList,
        connectionSaveLoading: connectionSaveLoading ?? this.connectionSaveLoading,
        connectionDeleteLoading: connectionDeleteLoading ?? this.connectionDeleteLoading,
        connectionTestLoading: connectionTestLoading ?? this.connectionTestLoading,
        connectionTestErrorLoading: connectionTestErrorLoading ?? this.connectionTestErrorLoading
      );

  @override
  List<Object?> get props => [connectLoading,connectionList,connectionSaveLoading,
    connectionDeleteLoading,connectionTestLoading,connectionTestErrorLoading];
}
