import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/structure_preview_sql.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

var previewSQLQuery="";
class StructureMoveColumnPopup extends StatefulWidget {
  const StructureMoveColumnPopup({super.key,});

  @override
  State<StructureMoveColumnPopup> createState() => _StructureMoveColumnPopupWidgetState();
}

class _StructureMoveColumnPopupWidgetState extends State<StructureMoveColumnPopup> {
  final ValueNotifier<List<String>> itemsNotifier = ValueNotifier([]);
  late HomeBloc homeBloc;
  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
    final homeState = homeBloc.state;
    final data = List<Columns>.from(homeState.structureListMap[Constants.tableId] ?? []);
    // Extract list of strings (e.g., names)
    final List<String> columnNames = data.map((column) => column.name??"").toList();
    // Update notifier value
    itemsNotifier.value = columnNames;
  }
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: contentBox(context)
      ),
    );
  }

  Widget contentBox(BuildContext context) {
    return RContainer(
        width: 651,
        bgColor: AppThemes.color5,
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(50.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  RText(
                    text: "Move Column",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: AppThemes.color9,
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: (){
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right:10.0),
                      child: RSVGIcon(
                        imageName: "cross",
                        imagePath: "svg",
                        width: 14,
                        height: 14,
                        color: AppThemes.color9,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5,),
              Align(
                alignment: Alignment.topLeft,
                child: RText(
                  text: "Move the columns by dragging them up and down",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    color: AppThemes.color8,
                  ),
                ),
              ),
              SizedBox(height: 28,),
              ValueListenableBuilder<List<String?>>(
                valueListenable: itemsNotifier,
                builder: (context, items, _) {
                  return items.length>20?
                  SizedBox(
                    height: 500,
                    child: ReorderableListView.builder(
                        itemCount: items.length,
                        onReorder: (oldIndex, newIndex) {
                          if (newIndex > oldIndex) newIndex -= 1;
                          final list = List<String>.from(items);
                          final item = list.removeAt(oldIndex);
                          list.insert(newIndex, item);
                          itemsNotifier.value = list;
                        },
                        buildDefaultDragHandles: false,
                        proxyDecorator: (child, index, animation) {
                          // Return the child as-is without extra elevation/background
                          return Material(
                            color: Colors.transparent, // No background
                            child: child,
                          );
                        },
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return Column(
                            key: ValueKey(item),
                            children: [
                              Container(
                                padding:const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                height: 44,
                                decoration: BoxDecoration(
                                  color: AppThemes.color2,
                                  border: Border.all(
                                    color: AppThemes.color4,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                        child: RText(
                                          text: item??"",
                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12,
                                            color: AppThemes.color8,
                                          ),
                                        )
                                    ),
                                    ReorderableDragStartListener(
                                      index: index,
                                      child: RSVGIcon(
                                        imageName: "dragging_icon",
                                        imagePath: "svg",
                                        width: 10,
                                        height: 14,
                                        color: AppThemes.color8,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10.0,)
                            ],
                          );
                        },
                      ),
                  )
                    :
                  ReorderableListView.builder(
                    itemCount: items.length,
                    shrinkWrap: true,
                    onReorder: (oldIndex, newIndex) {
                      if (newIndex > oldIndex) newIndex -= 1;
                      final list = List<String>.from(items);
                      final item = list.removeAt(oldIndex);
                      list.insert(newIndex, item);
                      itemsNotifier.value = list;
                    },
                    buildDefaultDragHandles: false,
                    proxyDecorator: (child, index, animation) {
                      // Return the child as-is without extra elevation/background
                      return Material(
                        color: Colors.transparent, // No background
                        child: child,
                      );
                    },
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Column(
                        key: ValueKey(item),
                        children: [
                          Container(
                            padding:const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppThemes.color2,
                              border: Border.all(
                                color: AppThemes.color4,
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                    child: RText(
                                      text: item??"",
                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                        color: AppThemes.color8,
                                      ),
                                    )
                                ),
                                ReorderableDragStartListener(
                                  index: index,
                                  child: RSVGIcon(
                                    imageName: "dragging_icon",
                                    imagePath: "svg",
                                    width: 10,
                                    height: 14,
                                    color: AppThemes.color8,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10.0,)
                        ],
                      );
                    },
                  );
                },
              ),

              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top:10,bottom:0.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      BlocListener<HomeBloc, HomeState>(
                        listenWhen: (previous, current) => previous.isStructurePreviewErrorMap[Constants.tableId] != current.isStructurePreviewErrorMap[Constants.tableId],
                        listener: (context, state) {
                          final isError = state.isStructurePreviewErrorMap[Constants.tableId] ?? false;
                          print("isError::${isError}");
                          if (isError==false) {
                            //Navigator.pop(context);
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return StructurePreviewSql();
                              },
                            );
                          }
                        },
                        child: BlocBuilder<HomeBloc, HomeState>(
                          buildWhen: (previous, current) => previous.isStructurePreviewLoadingMap[Constants.tableId] != current.isStructurePreviewLoadingMap[Constants.tableId],
                            builder: (context, state) {
                              final isLoading = state.isStructurePreviewLoadingMap[Constants.tableId] ?? false;
                            return HoverBuilder(
                              builder: (isHovered) {
                                return RContainerButton(
                                  isLoading: isLoading,
                                  loadingWidget: const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                    ),
                                  ),
                                  innerPadding: EdgeInsets.only(left: 10,right: 10),
                                  text: "Preview SQL",
                                  height: 30,
                                  width: 112,
                                  decoration: BoxDecoration(
                                    color: ColorConstants.transparent,
                                    border: Border.all(
                                      color: isHovered? AppThemes.color9 : AppThemes.color8,
                                      width: 1, // Border width
                                    ),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  borderRadius: 4.0,
                                  isIconSvg: false,
                                  svgIconLeft: Padding(
                                    padding: const EdgeInsets.only(left:5.0),
                                    child: RSVGIcon(
                                      imageName: "contact_plus",
                                      imagePath: "svg",
                                      color: AppThemes.color8,
                                      height: 15,
                                      width: 15,
                                    ),
                                  ),
                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                      fontWeight: FontWeight.w400,
                                    color: isHovered? AppThemes.color9:AppThemes.color8,
                                  ),
                                  onPressed: () {
                                    var items = itemsNotifier.value;
                                    List<Map<String, String>> columnOrders = [];
                                    for (var item in items) {
                                      columnOrders.add({"column_name": item});
                                    }
                                    homeBloc.add(StructureMoveColumnPreviewEvent(params: {
                                      "inputData": {
                                        "db_name": Constants.dbName,
                                        "table_name": Constants.tableName,
                                        "table_id": Constants.tableId,
                                        "action_type": "query",
                                        "column_orders": columnOrders
                                      }
                                    }));
                                  },
                                );
                              }
                            );
                          }
                        ),
                      ),
                      SizedBox(width: 5,),
                      BlocListener<HomeBloc, HomeState>(
                        listenWhen: (previous, current) => previous.isStructureEditErrorMap[Constants.tableId] != current.isStructureEditErrorMap[Constants.tableId],
                        listener: (context, state) {
                          final isError = state.isStructureEditErrorMap[Constants.tableId] ?? false;
                          print("isError::${isError}");
                          if (isError==false) {
                            Navigator.pop(context);
                          }
                        },
                        child: BlocBuilder<HomeBloc, HomeState>(
                            builder: (context, state) {
                              final isLoading = state.isStructureLoadingMap[Constants.tableId] ?? false;
                              return HoverBuilder(
                                builder: (isHovered) {
                                  return RContainerButton(
                                    isLoading: isLoading,
                                    loadingWidget: const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                      ),
                                    ),
                                    innerPadding: EdgeInsets.only(left: 10,right: 10),
                                    text: "Go",
                                    height: 30,
                                    width: 57,
                                    bgColor:  isHovered ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                    borderRadius: 4.0,
                                    isIconSvg: false,
                                    svgIconLeft: Padding(
                                      padding: const EdgeInsets.only(left:5.0),
                                      child: RSVGIcon(
                                        imageName: "contact_plus",
                                        imagePath: "svg",
                                        color: AppThemes.appBlueColor,
                                        height: 15,
                                        width: 15,
                                      ),
                                    ),
                                    textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                        fontWeight: FontWeight.w400,
                                      color: AppThemes.notificationCountColor,
                                    ),
                                    onPressed: () {
                                      var items = itemsNotifier.value;
                                      List<Map<String, String>> columnOrders = [];
                                      for (var item in items) {
                                        columnOrders.add({"column_name": item});
                                      }
                                      homeBloc.add(StructureMoveColumnEvent(params: {
                                        "inputData": {
                                          "db_name": Constants.dbName,
                                          "table_name": Constants.tableName,
                                          "table_id": Constants.tableId,
                                          "action_type": "execute",
                                          "column_orders": columnOrders
                                        }
                                      }));
                                    },
                                  );
                                }
                              );
                            }
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
