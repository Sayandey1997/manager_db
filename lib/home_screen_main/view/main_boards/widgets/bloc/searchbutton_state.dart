part of 'searchbutton_bloc.dart';

sealed class SearchbuttonState extends Equatable {
  const SearchbuttonState();
  
  @override
  List<Object> get props => [];
}

final class SearchbuttonInitial extends SearchbuttonState {}

class ClearSearchButton extends SearchbuttonState{
  final int trigger;

  const ClearSearchButton(this.trigger);
  
  @override
  List<Object> get props => [trigger];

}