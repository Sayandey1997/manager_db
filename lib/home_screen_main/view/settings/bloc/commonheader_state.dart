part of 'commonheader_bloc.dart';

sealed class CommonheaderState extends Equatable {
  final String headerText;

  const CommonheaderState({required this.headerText});

  @override
  List<Object> get props => [headerText];
}

final class CommonheaderInitial extends CommonheaderState {
  const CommonheaderInitial({required super.headerText});
}

final class CommonheaderUpdated extends CommonheaderState {
  const CommonheaderUpdated({required super.headerText});
}