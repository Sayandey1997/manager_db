
import 'package:equatable/equatable.dart';
import 'package:website_builder/core/common/bloc/api_bloc.dart';

class PreviewApiModel extends Equatable {
 final String ?widgetID;
 final ApiResponse? response;

  const PreviewApiModel({this.widgetID, this.response});

  @override
  List<Object?> get props => [widgetID, response];

}