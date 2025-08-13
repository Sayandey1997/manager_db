

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';


// var isDesEditFormShow = false;
//   var isDesignFormShow = false;
//   var formDesignActiontitle = "";
//   var actionDesignButtonText = "";
//   var formId, formContentId, formName;
//   Forms? formItemValue;
//   FormInput? formInputValue;

//   var isScaleSelect = false;
//   var isProperties = true;
//   var onTabVal = "";
//   var gridUnit = 100.0;
//   var interval = 100.0;
//   double currentScale = 1.0;
//   var isFrameVisible = true;
//   bool? isAdd = true;
//   bool? isSubChildForPage = false;
//   int? editPosition;
//   int? parentId = 0;
//   String? pageId;
//   Pages? pages;
//   Menu? menus;
//   var editSelectedInputType = "";

//   Offset? center;
class EditorViewState extends Equatable {
 final String selectedParentOption;
final  String selectedChildOption;
/// show or hide the right panel
final bool isRightPanelShow;
/// show or hide the right panel notifier
final bool isRightPanelShowNotifier;
/// show or hide the create form
final bool isCreateFormShow;
/// show or hide the edit form
final bool isDesEditFormShow;
/// form design action title
final String formDesignActiontitle;
/// action design button text
final String actionDesignButtonText;
/// form id
final int? formId;
/// form content id
final int? formContentId;
/// form name
final String? formName;

/// show or hide the scale select
final bool isScaleSelect;
/// show or hide the properties
final bool isProperties;
/// on tab value
final String onTabVal;
/// grid unit
final double gridUnit;
/// interval
final double interval;
/// current scale
final double currentScale;
/// show or hide the frame
final bool isFrameVisible;
/// is add
final bool? isAdd;
/// is sub child for page
final bool? isSubChildForPage;
/// edit position
final int? editPosition;
/// parent id
final int? parentId;
/// page id
final String? pageId;
/// edit selected input type
final String editSelectedInputType;
/// center
final Offset? center;

  const EditorViewState({this.selectedParentOption = 'Desktop', this.selectedChildOption = '1920x1080',
    this.isRightPanelShow = true, this.isRightPanelShowNotifier = false, this.isCreateFormShow = false,
    this.isDesEditFormShow = false, this.formDesignActiontitle = '', this.actionDesignButtonText = '',
    this.formId, this.formContentId, this.formName,
    this.isScaleSelect = false, this.isProperties = true, this.onTabVal = '', this.gridUnit = 100.0, this.interval = 100.0,
    this.currentScale = 1.0, this.isFrameVisible = true, this.isAdd, this.isSubChildForPage = false,
    this.editPosition, this.parentId, this.pageId, this.editSelectedInputType = '', this.center
    });
  @override
  List<Object?> get props => [selectedParentOption, selectedChildOption, isRightPanelShow, isRightPanelShowNotifier, isCreateFormShow, isDesEditFormShow,
    formDesignActiontitle, actionDesignButtonText, formId, formContentId, formName,
    isScaleSelect, isProperties, onTabVal, gridUnit, interval, currentScale, isFrameVisible, isAdd, isSubChildForPage,
    editPosition, parentId, pageId,editSelectedInputType, center];

  /// copyWith method to update the state
  EditorViewState copyWith({
    String? selectedParentOption,
    String? selectedChildOption,
    bool? isRightPanelShow,
    bool? isRightPanelShowNotifier,
    bool? isCreateFormShow, 
    bool? isDesEditFormShow,
   String? formDesignActiontitle,
   String? actionDesignButtonText,
   int? formId,
    int? formContentId,
    String? formName,
    bool? isScaleSelect,
    bool? isProperties,
    String? onTabVal,
    double? gridUnit,
    double? interval,
    double? currentScale,
    bool? isFrameVisible,
    bool? isAdd,
    bool? isSubChildForPage,
    int? editPosition,
    int? parentId,
    String? pageId,
    String? editSelectedInputType,
    Offset? center
  }) {
    return EditorViewState(
      selectedParentOption: selectedParentOption ?? this.selectedParentOption,
      selectedChildOption: selectedChildOption ?? this.selectedChildOption,
      isRightPanelShow: isRightPanelShow ?? this.isRightPanelShow,
      isRightPanelShowNotifier: isRightPanelShowNotifier ?? this.isRightPanelShowNotifier,
      isCreateFormShow: isCreateFormShow ?? this.isCreateFormShow,
      isDesEditFormShow: isDesEditFormShow ?? this.isDesEditFormShow,
      formDesignActiontitle: formDesignActiontitle ?? this.formDesignActiontitle,
      actionDesignButtonText: actionDesignButtonText ?? this.actionDesignButtonText,
      formId: formId ?? this.formId,
      formContentId: formContentId ?? this.formContentId,
      formName: formName ?? this.formName,
      isScaleSelect: isScaleSelect ?? this.isScaleSelect,
      isProperties: isProperties ?? this.isProperties,
      onTabVal: onTabVal ?? this.onTabVal,
      gridUnit: gridUnit ?? this.gridUnit,
      interval: interval ?? this.interval,
      currentScale: currentScale ?? this.currentScale,
      isFrameVisible: isFrameVisible ?? this.isFrameVisible,
      isAdd: isAdd ?? this.isAdd,
      isSubChildForPage: isSubChildForPage ?? this.isSubChildForPage,
      editPosition: editPosition ?? this.editPosition,
      parentId: parentId ?? this.parentId,
      pageId: pageId ?? this.pageId,
      editSelectedInputType: editSelectedInputType ?? this.editSelectedInputType,
      center: center ?? this.center
    );
  }
}