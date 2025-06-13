import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/scrollConfigBehvior.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class CreateTablePopup extends StatefulWidget {
  final void Function(String?)? onTap;
  String? tableType="create";
  TableModelClass? node;

  CreateTablePopup({this.onTap, this.node, this.tableType});

  @override
  State<CreateTablePopup> createState() => _SelectPopupWidgetState();
}

class _SelectPopupWidgetState extends State<CreateTablePopup> {
  static final _formCreateTablePopupKey = GlobalKey<FormState>();
  final _createFieldKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isErrorShow = ValueNotifier<bool>(false);

  final _createColumnKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isColumnErrorShow = ValueNotifier<bool>(false);

  Offset columnMouseOffset = Offset.zero;
  OverlayEntry? overlayColumnMenu;
  List<String> columnMenuArray =
      List.generate(100, (index) => (index + 1).toString());

  final TextEditingController _tableNameTextController =
      TextEditingController();
  final TextEditingController _numberColumnTextController =
      TextEditingController();
  String? tableName;
  String? numberOfColumn;

  @override
  void initState() {
    super.initState();
    if(widget.tableType=="update"){
      _tableNameTextController.text=widget.node!.tableName;
      _numberColumnTextController.text=widget.node!.numberOfColumn;
    }if(widget.tableType=="rename"){
      _tableNameTextController.text=widget.node!.tableName;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        if (overlayColumnMenu != null) {
          if (overlayColumnMenu!.mounted) {
            overlayColumnMenu!.remove();
          }
          overlayColumnMenu = null;
        }
      },
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        elevation: 0.0,
        backgroundColor: Colors.transparent,
        child: contentBox(context),
      ),
    );
  }

  Widget contentBox(BuildContext context) {
    return RContainer(
        width: 430,
        bgColor: AppThemes.getCardColor(),
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(35.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RText(
                          text: widget.tableType=="rename"?"Rename Table":widget.tableType=="create"?'Create Table':"Update Table",
                          style: TextStyleTypography.typoMediumStyle24
                              .copyWith(fontWeight: FontWeight.w600),
                          color: Theme.of(context).colorScheme.onPrimary),
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          if (overlayColumnMenu != null) {
                            if (overlayColumnMenu!.mounted) {
                              overlayColumnMenu!.remove();
                            }
                            overlayColumnMenu = null;
                          }
                          Navigator.pop(context, true);
                        },
                        child: RContainer(
                          decoration: BoxDecoration(
                            color: ColorConstants.transparent,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: ColorConstants.transparent, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          padding: 3,
                          child: RSVGIcon(
                            imageName: "remove",
                            imagePath: "svg",
                            height: 24.0,
                            width: 24.0,
                            color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Form(
                  key: _formCreateTablePopupKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RText(
                          text: 'Table Name',
                          style: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w400),
                          color: Theme.of(context).colorScheme.onPrimary),
                      const SizedBox(
                        height: 6,
                      ),
                      ValueListenableBuilder<bool>(
                        valueListenable: isErrorShow,
                        builder: (context, hasError, child) {
                          return RInputText(
                            key: _createFieldKey,
                            controller: _tableNameTextController,
                            labelText: '',
                            isEndContainerShow: true,
                            height: hasError ? 70 : 44,
                            // Dynamic height based on error state
                            borderWidth: 1,
                            borderType: BorderType.Default,
                            width: double.infinity,
                            textColor: Theme.of(context).colorScheme.onPrimary,
                            cursorColor: Theme.of(context).colorScheme.onPrimary,
                            bgColor: ColorConstants.transparent,
                            textFieldDecorationFilled:true,
                            fillColor: Theme.of(context).scaffoldBackgroundColor,
                            hintTextColor: Theme.of(context).hintColor,
                            borderColor: Theme.of(context).dividerColor,
                            focusColor: Theme.of(context).colorScheme.onPrimary,
                            errorMessage: "Please enter Table Name",
                            contentPadding: const EdgeInsets.only(
                                left: 14.0, top: 4.0, right: 14, bottom: 4),
                            enabled: true,
                            hintTextString: 'Enter Name',
                            fontSize: 14,
                            verticalGap: 14,
                            cornerRadius: 4,
                            fontWeight: FontWeight.w400,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            isValidationRequired: true,
                            onEditingComplete: () {},
                            onValued: (val) {},
                          );
                        },
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      widget.tableType=="rename"?Container():RText(
                          text: 'Number of Column',
                          style: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w400),
                          color: Theme.of(context).colorScheme.onPrimary),
                      widget.tableType=="rename"?Container():const SizedBox(
                        height: 6,
                      ),
                      widget.tableType=="rename"?Container():PopupMenuButton<int>(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 360,height: 200),
                        offset: Offset(0.0, 49),
                        padding: EdgeInsets.zero, // Remove default button padding
                        onSelected: (int selectedIndex) {
                          _numberColumnTextController.text=columnMenuArray[selectedIndex];
                        },
                        color: AppThemes.getCardColor(),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        itemBuilder: (BuildContext context) {
                          return List.generate(columnMenuArray.length, (index) {
                            return PopupMenuItem<int>(
                              height: 25,
                              value: index,
                              padding: EdgeInsets.zero, // Remove item padding
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                child: ScrollConfiguration(
                                  behavior:customScrollConfigBeh(context),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        (columnMenuArray[index] == _numberColumnTextController.text)?
                                        Container(
                                          height: 12.0,
                                          width: 12.0,
                                          child: RSVGIcon(
                                            imageName: "tick",
                                            imagePath: "svg",
                                            height: 12.0,
                                            width: 12.0,
                                            color: Theme.of(context).colorScheme.onPrimary,
                                          ),
                                        )
                                            : Container(
                                          height: 12.0,
                                          width: 12.0,
                                        ),
                                        SizedBox(width: 8.0,),
                                        Text(
                                          columnMenuArray[index],
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Theme.of(context).colorScheme.onPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          });
                        },
                        child: IgnorePointer(
                            ignoring: true,
                            child: ValueListenableBuilder<bool>(
                              valueListenable: isColumnErrorShow,
                              builder: (context, hasError, child) {
                                return RInputText(
                                  controller: _numberColumnTextController,
                                  key: _createColumnKey,
                                  labelText: '',
                                  isEndContainerShow: true,
                                  height: hasError ? 70 : 44,
                                  borderWidth: 1,
                                  borderType: BorderType.Default,
                                  width: double.infinity,
                                  textColor: Theme.of(context).colorScheme.onPrimary,
                                  cursorColor: Theme.of(context).colorScheme.onPrimary,
                                  bgColor: ColorConstants.transparent,
                                  textFieldDecorationFilled:true,
                                  fillColor: Theme.of(context).scaffoldBackgroundColor,
                                  hintTextColor: Theme.of(context).hintColor,
                                  borderColor: Theme.of(context).dividerColor,
                                  focusColor: Theme.of(context).colorScheme.onPrimary,
                                  errorMessage: "Please enter number of column",
                                  contentPadding: const EdgeInsets.only(
                                      left: 14.0, top: 4.0, right: 14, bottom: 4),
                                  enabled: true,
                                  hintTextString: 'Select number of column',
                                  readOnly: true,
                                  fontSize: 14,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  fontWeight: FontWeight.w400,
                                  inputType: InputType.Text,
                                  isDropDownShow: false,
                                  inputTextSuffixShow: true,
                                  suffixBoxContraints: const BoxConstraints(
                                    minWidth: 24,
                                    minHeight: 24,
                                  ),
                                  isValidationRequired: true,
                                  onEditingComplete: () {},
                                  onValued: (val) {},
                                  suffixIcon: Padding(
                                    padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                    child: MouseRegion(
                                      onHover: (event) {
                                        columnMouseOffset = event.position;
                                      },
                                      child: InkWell(
                                        onTap: () {
                                          //_showCustomPopupMenu(context, _createColumnKey,_numberColumnTextController);
                                        },
                                        child: RSVGIcon(
                                          imageName: "arrow_down",
                                          imagePath: "svg",
                                          height: 16.0,
                                          width: 16.0,
                                        ),
                                      ),
                                    ),
                                  ),
                                  onTab: () {
                                    //_showCustomPopupMenu(context, _createColumnKey,_numberColumnTextController);
                                  },
                                );
                              },
                            ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                GestureDetector(
                  onTap: () {
                    if(widget.tableType=="create"){
                      if (_formCreateTablePopupKey.currentState!.validate()) {
                        isErrorShow.value = false;
                        isColumnErrorShow.value = false;
                        tableName = _tableNameTextController.text;
                        numberOfColumn = _numberColumnTextController.text;
                        if (numberOfColumn == null || numberOfColumn!.isEmpty) {
                          numberOfColumn = '0';
                        }
                        int counter = 0;
                        List<ColumnModelClass> newList = [];
                        for (int i = 0; i < int.parse(numberOfColumn!); i++) {
                          newList.add(ColumnModelClass(
                              columnName: "Column_" + (i + 1).toString(),
                              columnOldName: "Column_" + (i + 1).toString(),
                              columnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                              oldColumnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                              columnType: "",
                              oldColumnType: "",
                              columnLength: "",
                              oldColumnLength: "",
                              columnDefault: "",
                              oldColumnDefault: "",
                              columnDefaultValue: "",
                              oldColumnDefaultValue: "",
                              columnCollation: "",
                              oldColumnCollation: "",
                              columnAttributes: "",
                              oldColumnAttributes: "",
                              columnNull: false,
                              oldColumnNull: false,
                              columnIndex: "",
                              oldColumnIndex:"",
                              columnAI: false,
                              oldColumnAI: false,
                              columnComment: "",
                              oldColumnComment: "",
                              columnVirtuality: "",
                              oldColumnVirtuality: "",
                              columnVirtualityValue: "",
                              oldColumnVirtualityValue: "",
                              columnMoveType: "",
                              oldColumnMoveType: "",
                              columnMediaType: "",
                              oldColumnMediaType: "",
                              columnDisplayTransformation: "",
                              oldColumnDisplayTransformation: "",
                              columnDisplayTransformationOption: "",
                              oldColumnDisplayTransformationOption: "",
                              columnInputTransformation: "",
                              oldColumnInputTransformation: "",
                              columnInputTransformationOption: "",
                              oldColumnInputTransformationOption: ""
                          ));
                        }


                        TableModelClass tableModelClass = TableModelClass(
                            tableName: tableName!,
                            tableComments: "",
                            numberOfColumn: numberOfColumn!,
                            bg_color: "",
                            tableId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                            columnModelClass: newList);
                        var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;
                        TablePositionModel tablePositionmodel= TablePositionModel(positionOffset: Offset(0.0,0.0), tableId: tableModelClass.tableId);
                        var positions = [...homeState.tablePositions, tablePositionmodel];
                        BlocProvider.of<HomeBloc>(context).add(TablePositionsEvent(positions));

                        TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableModelClass.tableId);
                        var tableColumnHeightWidth = [...homeState.tableColumnHeightWidth, tableColumnHeightWidthModel];

                        BlocProvider.of<HomeBloc>(context).add(TableColumnHeightWidthEvent(tableColumnHeightWidth));

                        BlocProvider.of<HomeBloc>(context)
                            .add(CreateNewTable(tableModelClass));

                        widget.onTap!("created");
                        Navigator.pop(context, true);
                      }
                      else {
                        isErrorShow.value = true;
                        isColumnErrorShow.value = true;
                      }
                    }
                    else if(widget.tableType=="update"){
                      if (_formCreateTablePopupKey.currentState!.validate()) {
                        isErrorShow.value = false;
                        isColumnErrorShow.value = false;
                        tableName = _tableNameTextController.text;
                        numberOfColumn = _numberColumnTextController.text;
                        if (numberOfColumn == null || numberOfColumn!.isEmpty) {
                          numberOfColumn = '0';
                        }
                        int counter = 0;
                        List<ColumnModelClass> newList = [];
                        for (int i = 0; i < int.parse(numberOfColumn!); i++) {
                          newList.add(ColumnModelClass(
                              columnName: "Column_" + (i + 1).toString(),
                              columnOldName: "Column_" + (i + 1).toString(),
                              columnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                              oldColumnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                              columnType: "",
                              oldColumnType: "",
                              columnLength: "",
                              oldColumnLength: "",
                              columnDefault: "",
                              oldColumnDefault: "",
                              columnDefaultValue: "",
                              oldColumnDefaultValue: "",
                              columnCollation: "",
                              oldColumnCollation: "",
                              columnAttributes: "",
                              oldColumnAttributes: "",
                              columnNull: false,
                              oldColumnNull: false,
                              columnIndex: "",
                              oldColumnIndex:"",
                              columnAI: false,
                              oldColumnAI: false,
                              columnComment: "",
                              oldColumnComment: "",
                              columnVirtuality: "",
                              oldColumnVirtuality: "",
                              columnVirtualityValue: "",
                              oldColumnVirtualityValue: "",
                              columnMoveType: "",
                              oldColumnMoveType: "",
                              columnMediaType: "",
                              oldColumnMediaType: "",
                              columnDisplayTransformation: "",
                              oldColumnDisplayTransformation: "",
                              columnDisplayTransformationOption: "",
                              oldColumnDisplayTransformationOption: "",
                              columnInputTransformation: "",
                              oldColumnInputTransformation: "",
                              columnInputTransformationOption: "",
                              oldColumnInputTransformationOption: ""
                          ));
                        }
                        if(widget.node!=null){
                          TableModelClass tableModelClass = TableModelClass(
                              tableName: tableName!,
                              tableComments: "",
                              numberOfColumn: numberOfColumn!,
                              bg_color: "",
                              tableId: widget.node!.tableId,
                              columnModelClass: newList);
                          BlocProvider.of<HomeBloc>(context)
                              .add(UpdateTable(tableModelClass));
                        }

                        Navigator.pop(context, true);
                      } else {
                        isErrorShow.value = true;
                        isColumnErrorShow.value = true;
                      }
                    }
                    else if(widget.tableType=="rename"){
                      if (_formCreateTablePopupKey.currentState!.validate()) {
                        isErrorShow.value = false;
                        tableName = _tableNameTextController.text;
                        numberOfColumn = _numberColumnTextController.text;
                        if (numberOfColumn == null || numberOfColumn!.isEmpty) {
                          numberOfColumn = '0';
                        }
                        if(widget.node!=null){
                          TableModelClass tableModelClass = TableModelClass(
                              tableName: tableName!,
                              tableComments: "",
                              numberOfColumn: widget.node!.numberOfColumn,
                              bg_color: "",
                              tableId: widget.node!.tableId,
                              columnModelClass: widget.node!.columnModelClass);
                          BlocProvider.of<HomeBloc>(context)
                              .add(UpdateTable(tableModelClass));
                        }

                        Navigator.pop(context, true);
                      } else {
                        isErrorShow.value = true;
                        isColumnErrorShow.value = true;
                      }
                    }


                  },
                  child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: AppThemes.commonTableButtonColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: RText(
                        text: widget.tableType=="rename"?"Rename": widget.tableType=="create"?'Create':"Update",
                        color: AppThemes.darkIconColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ));
  }
}
