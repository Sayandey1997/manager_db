// import 'package:equatable/equatable.dart';
// import 'package:website_builder/features/select_template/models/get_project_response.dart';
//
// class ChooseTemplateState extends Equatable {
//   final bool isLoading;
//   final List<Project> items;
//   final String? searchQuery;
//
//
//   const ChooseTemplateState(
//       {this.items = const [],
//       this.isLoading = false,
//       this.searchQuery});
//
//   /// get search list
//   List<Project> get searchList {
//     if (searchQuery == null || searchQuery!.isEmpty) {
//       return items;
//     } else {
//       return items
//           .where((item) =>
//               item.cmsProjectName!
//                   .toLowerCase()
//                   .contains(searchQuery!.toLowerCase()) ||
//               item.cmsProjectId
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchQuery!.toLowerCase()))
//           .toList();
//     }
//   }
//   @override
//   List<Object?> get props =>
//       [items, isLoading, searchQuery];
//   ChooseTemplateState copyWith({
//     List<Project>? items,
//     bool? isLoading,
//     String? searchQuery,
//   }) {
//     return ChooseTemplateState(
//       items: items ?? this.items,
//       isLoading: isLoading ?? this.isLoading,
//       searchQuery: searchQuery ?? this.searchQuery,
//     );
//   }
// }
//
// class TemplateErrorState extends ChooseTemplateState {
//   final String error;
//
//   TemplateErrorState(this.error);
// }
//
