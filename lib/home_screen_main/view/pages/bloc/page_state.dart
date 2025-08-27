import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/get_pages_data.dart';

 class PageState extends Equatable {
  final  List<Pages> pages;
  final List<Pages> subPages;
 final List<Pages> modal;
  final List<Pages> components;
  final bool isLoading;
  PageState({this.pages = const [], this.subPages = const [], this.modal = const [], this.components = const [],
      this.isLoading = false});

  @override
  List<Object> get props => [pages, subPages, modal, components, isLoading];

  /// copyWith method to create a new instance of the state with updated values
  PageState copyWith({
    List<Pages>? pages,
    List<Pages>? subPages,
    List<Pages>? modal,
    List<Pages>? components,
    final bool? isLoading
  }) => PageState(
      pages: pages ?? this.pages,
      subPages: subPages ?? this.subPages,
      modal: modal ?? this.modal,
      components: components ?? this.components,
      isLoading: isLoading ?? this.isLoading
  
  );


}

// class PageInitialState extends PageState {}

// class LoadingState extends PageState {}

// class PageLoadedState extends PageState {
//   final List<Pages> items; // Replace with your data modelzz
//   PageLoadedState(this.items);
// }

// // class SubPageLoadedState extends PageState {
// //   final List<Pages> items; // Replace with your data model
// //   SubPageLoadedState(this.items);
// // }

// class AddPageLoadedState extends PageState {
//   final List<Pages> items;
//   //final AddComponentModel addComponentModel; // Replace with your data model
//   final bool isAdding;
//   AddPageLoadedState(/*this.addComponentModel,*/ this.items, {this.isAdding = false});

//   @override
//   List<Object> get props => [/*addComponentModel,*/ items, isAdding];
// }

// class AddSubPageLoadedState extends PageState {
//   final List<Pages> items;
//   final bool isAdding;
//   AddSubPageLoadedState( this.items, {this.isAdding = false});

//   @override
//   List<Object> get props => [items, isAdding];
// }

// class DeletePageLoadedState extends PageState {
//   final List<Pages> items; // Replace with your data model
//   final bool isDeleting;
//   DeletePageLoadedState(this.items, {this.isDeleting = false});

//   @override
//   List<Object> get props => [items, isDeleting];
// }

// // class AddSubPageLoadedState extends PageState {
// //   final AddComponentModel addComponentModel; // Replace with your data model
// //   AddSubPageLoadedState(this.addComponentModel);
// //
// //   @override
// //   List<Object> get props => [addComponentModel];
// // }

// class PageErrorState extends PageState {
//   final String error;

//   PageErrorState(this.error);
// }

// class ListBlocState {
//   final List<int> items;

//   ListBlocState({
//     required this.items,
//   });

//   ListBlocState copyWith({
//     List<int>? items,
//   }) {
//     return ListBlocState(
//       items: items ?? this.items,
//     );
//   }

//   @override
//   List<Object?> get props => [items];
// }
