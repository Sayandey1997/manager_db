part of 'commonheader_bloc.dart';

sealed class CommonheaderEvent extends Equatable {
  const CommonheaderEvent();

  @override
  List<Object> get props => [];
}

final class UpdateHeaderText extends CommonheaderEvent {
  final String newHeaderText;

  const UpdateHeaderText(this.newHeaderText);

  @override
  List<Object> get props => [newHeaderText];
}