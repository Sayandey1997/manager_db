part of 'gen_setup_page_bloc.dart';

sealed class GenSetupPageEvent extends Equatable {
  const GenSetupPageEvent();

  @override
  List<Object> get props => [];
}

class FetchGenSetUpDataEvent extends GenSetupPageEvent{
  final int projectId;
  
 const FetchGenSetUpDataEvent({required this.projectId});


 @override
  List<Object> get props => [projectId];
}