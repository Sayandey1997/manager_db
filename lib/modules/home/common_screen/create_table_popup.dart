import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';
import 'package:sql_manager/modules/home/model/table_model_class.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class CreateTablePopup extends StatefulWidget {
  final void Function(String?)? onTap;

  CreateTablePopup({this.onTap});

  @override
  State<CreateTablePopup> createState() => _SelectPopupWidgetState();
}

class _SelectPopupWidgetState extends State<CreateTablePopup> {
  static final _columnNumberKey = GlobalKey<FormState>();
  static final _formKey = GlobalKey<FormState>();
  final _createFieldKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isErrorShow = ValueNotifier<bool>(false);

  final _createColumnKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isColumnErrorShow = ValueNotifier<bool>(false);

  Offset columnMouseOffset = Offset.zero;
  OverlayEntry? overlayColumnMenu;
  List<String> columnMenuArray =
      List.generate(101, (index) => (index + 1).toString());

  final TextEditingController _tableNameTextController =
      TextEditingController();
  final TextEditingController _numberColumnTextController =
      TextEditingController();
  String? tableName;
  String? numberOfColumn;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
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
          padding: const EdgeInsets.all(30.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RText(
                          text: 'Create Table',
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
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RText(
                          text: 'Table Name',
                          style: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w700),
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
                        height: 20,
                      ),
                      RText(
                          text: 'Number of Column',
                          style: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w700),
                          color: Theme.of(context).colorScheme.onPrimary),
                      const SizedBox(
                        height: 6,
                      ),
                      PopupMenuButton<int>(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 370,height: 200),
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
                  height: 20,
                ),
                GestureDetector(
                  onTap: () {
                    if (overlayColumnMenu != null) {
                      if (overlayColumnMenu!.mounted) {
                        overlayColumnMenu!.remove();
                      }
                    }
                    if (_formKey.currentState!.validate()) {
                      isErrorShow.value = false;
                      isColumnErrorShow.value = false;
                      tableName = _tableNameTextController.text;
                      numberOfColumn = _numberColumnTextController.text;
                      if (numberOfColumn == null || numberOfColumn!.isEmpty) {
                        numberOfColumn = '0';
                      }
                      List<ColumnModelClass> newList = [];
                      for (int i = 0; i < int.parse(numberOfColumn!); i++) {
                        newList.add(ColumnModelClass(
                            columnName: "Column_" + (i + 1).toString(),
                            columnId: DateTime.now().add(Duration(minutes: i)).millisecondsSinceEpoch.toString(),
                            columnType: "VARCHAR",
                            columnLength: "",
                            columnDefault: "",
                            columnCollation: "",
                            columnAttributes: "",
                            columnNull: false,
                            columnIndex: "",
                            columnAI: false,
                            columnComment: "",
                            columnVirtuality: "",
                            columnMoveType: "",
                            columnMediaType: "",
                            columnDisplayTransformation: "",
                            columnDisplayTransformationOption: "",
                            columnInputTransformation: "",
                            columnInputTransformationOption: ""
                        ));
                      }

                      TableModelClass tableModelClass = TableModelClass(
                          tableName: tableName!,
                          numberOfColumn: numberOfColumn!,
                          bg_color: "",
                          tableId:
                              DateTime.now().millisecondsSinceEpoch.toString(),
                          columnModelClass: newList);
                      BlocProvider.of<HomeBloc>(context)
                          .add(CreateNewTable(tableModelClass));

                      Navigator.pop(context, true);
                    } else {
                      isErrorShow.value = true;
                      isColumnErrorShow.value = true;
                    }
                  },
                  child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: AppThemes.commonTableButtonColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: RText(
                        text: 'Create',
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


  void _showCustomPopupMenu(
      BuildContext context, GlobalKey<FormFieldState> createColumnKey, TextEditingController numberColumnTextController,

      ) {

    final GlobalKey _menuColumnKey = GlobalKey();
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    ValueNotifier<double> dynamicHeightNotifier = ValueNotifier<double>(0);
    int existingIndex = columnMenuArray.indexOf(numberColumnTextController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayColumnMenu != null) {
      if (overlayColumnMenu!.mounted) {
        overlayColumnMenu!.remove();
      }
      overlayColumnMenu = null;
    }
    if (createColumnKey.currentContext == null) {
      return;
    }

    final RenderBox? renderBox = createColumnKey.currentContext!.findRenderObject() as RenderBox?;

    if (renderBox == null || !renderBox.attached) {
      return;
    }

    var offset = renderBox.localToGlobal(Offset.zero);
    double availableSpaceBelow = MediaQuery.of(context).size.height - offset.dy - renderBox.size.height;

    // Define a minimum space threshold for the popup
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    double offsetTop = offset.dy + renderBox.size.height + 5;

    // Check if there is enough space below the RenderBox
    if (availableSpaceBelow < maxHeight) {
      // If not enough space below, open the menu above
      offsetTop = offset.dy - maxHeight - 60;
    }

    overlayColumnMenu = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        //onTap: _removeOverlay,
        child: ValueListenableBuilder<double>(
            valueListenable: dynamicHeightNotifier,
            builder: (context,_dynamicHeightNotifier,child) {
              // Define a minimum space threshold for the popup
              const double minHeight = 0; // Set minimum height
              const double maxHeight = 168; // Set maximum height
              double offsetTop = offset.dy + renderBox.size.height + 5;
              if (availableSpaceBelow < maxHeight) {
                // If not enough space below, open the menu above
                offsetTop = offset.dy - _dynamicHeightNotifier-20;
              }
            return Stack(
              children: [
                Positioned(
                  right: offset.dx,
                  top: offsetTop,
                  child: Material(
                    color: Colors.transparent,
                    child: StatefulBuilder(
                      builder: (context, setState) {
                        return Builder(
                            builder: (context) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                final renderBox = _menuColumnKey.currentContext?.findRenderObject() as RenderBox?;
                                if (renderBox != null) {
                                  final size = renderBox.size;
                                  dynamicHeightNotifier.value =size.height;
                                }
                              });
                            return Container(
                              key: _menuColumnKey,
                              width: 370,
                              constraints: BoxConstraints(
                                minHeight: minHeight, // Minimum height
                                maxHeight: maxHeight, // Maximum height
                              ),
                              decoration: ShapeDecoration(
                                color: AppThemes.getCardColor(),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4.0),
                                ),
                              ),
                              child:  ValueListenableBuilder<int?>(
                                valueListenable: selectedItemNotifier,
                                builder: (context, selectedItem, child) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top:13.0, bottom: 13.0),
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      // Allows ListView to adapt to content size
                                      padding: EdgeInsets.zero,
                                      itemCount: columnMenuArray.length,
                                      itemBuilder: (context, index) {
                                        bool isSelected = selectedItem == index;
                                        ValueNotifier<bool> isHoveredNotifier = ValueNotifier<bool>(false);
                                        return GestureDetector(
                                          onTap: () {
                                            numberColumnTextController.text = columnMenuArray[index];
                                            if (isSelected) {
                                              // Deselect if already selected (optional)
                                              selectedItemNotifier.value = null;
                                            } else {
                                              selectedItemNotifier.value = index;
                                              if (overlayColumnMenu != null) {
                                                if (overlayColumnMenu!.mounted) {
                                                  overlayColumnMenu!.remove();
                                                }
                                                overlayColumnMenu = null;
                                              }
                                            }
                                          },
                                          child: MouseRegion(
                                            onEnter: (_) => isHoveredNotifier.value = true,
                                            onExit: (_) => isHoveredNotifier.value = false,
                                            child: ValueListenableBuilder<bool>(
                                                valueListenable: isHoveredNotifier,
                                                builder: (context, isHovered, child) {
                                                  return Container(
                                                    decoration: BoxDecoration(
                                                      color: isHovered || isSelected
                                                          ? Theme.of(context).colorScheme.background
                                                          : Colors.transparent,
                                                      //borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 4.0, horizontal: 6.0),
                                                      child: Row(
                                                        children: [
                                                          isHovered || isSelected
                                                              ? Container(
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
                                                          const SizedBox(width: 8),
                                                          RText(
                                                            text: "${columnMenuArray[index]}",
                                                            style: TextStyleTypography.typoNormalStyle12
                                                                .copyWith(
                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 12,
                                                              decoration: TextDecoration.none,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                }
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              )
                            );
                          }
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          }
        ),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (overlayColumnMenu != null && Overlay.of(context) != null) {
        Overlay.of(context).insert(overlayColumnMenu!);
      }
    });
  }
}
