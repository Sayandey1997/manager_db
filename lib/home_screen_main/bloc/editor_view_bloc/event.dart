
import 'package:equatable/equatable.dart';

abstract class EditorViewEvent extends Equatable{
  const EditorViewEvent();
}
/// update the editor view
class UpdateEditorViewEvent extends EditorViewEvent{
  final String? selectedParentOption;
final  String? selectedChildOption;
  const UpdateEditorViewEvent({this.selectedParentOption, this.selectedChildOption});
  @override
  List<Object?> get props => [selectedParentOption, selectedChildOption];
}