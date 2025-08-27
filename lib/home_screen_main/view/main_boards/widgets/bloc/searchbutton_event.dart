part of 'searchbutton_bloc.dart';

sealed class SearchbuttonEvent extends Equatable {
  const SearchbuttonEvent();

  @override
  List<Object> get props => [];
}

class ClearSearchButtonEvent extends SearchbuttonEvent{
  final int trigger;

  const ClearSearchButtonEvent(this.trigger);
  
  @override
  List<Object> get props => [trigger];


}