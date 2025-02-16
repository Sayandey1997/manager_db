import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

ValueNotifier<int> selectedItemId = ValueNotifier<int>(-1);
class NewDashboardLeftPanel1 extends StatefulWidget {


  const NewDashboardLeftPanel1({super.key,this.onTileTapped});

  final void Function(String?,String?, DatabaseModel)? onTileTapped;

  @override
  State<NewDashboardLeftPanel1> createState() => _NewDashboardLeftPanel1State();
}

class _NewDashboardLeftPanel1State extends State<NewDashboardLeftPanel1> {
  HomeBloc? homeBloc;
  ValueNotifier<List<DatabaseModel>> filteredDatabasesNotifier = ValueNotifier<List<DatabaseModel>>([]);
  TextEditingController searchController = TextEditingController();
  List<DatabaseModel> databases = [];




  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context);
    homeBloc?.add(GetDatabaseEvent());
  }

  @override
  void dispose() {
    searchController.removeListener(_filterSearchResults);  // Clean up listener
    filteredDatabasesNotifier.dispose();
    super.dispose();
  }

  void _filterSearchResults() {
    // Filter the data based on search query
    if (searchController.text.isEmpty) {
      // If search query is empty, show all items
      filteredDatabasesNotifier.value = List.from(databases);
    } else {
      // Filter the list based on the search query
      filteredDatabasesNotifier.value = databases.where((node) {
        return node.name!
            .toLowerCase()
            .contains(searchController.text.toLowerCase());
      }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Scrollable content
        Expanded(
          child: RContainer(
            height: MediaQuery.of(context).size.height,
            bgColor: ColorConstants.black20,
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: ColorConstants.black19,
                  width: 1.0,
                ),
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 11.0, right: 11.0, top: 17),
                  child: RInputText(
                    labelText: '',
                    controller: searchController,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                      child: RSVGIcon(
                        imageName: "icon_search",
                        imagePath: "svg",
                        height: 18.0,
                        width: 18.0,
                        color: ColorConstants.white,
                      ),
                    ),
                    prefixBoxContraints: const BoxConstraints(
                      minWidth: 24,
                      minHeight: 24,
                    ),
                    isEndContainerShow: true,
                    height: 40,
                    width: 275,
                    textColor: ColorConstants.black21,
                    color: ColorConstants.black4,
                    contentPadding: const EdgeInsets.only(
                        left: 14.0, top: 4.0, right: 14, bottom: 4),
                    enabled: true,
                    cursorColor: ColorConstants.black4,
                    bgColor: ColorConstants.black0,
                    hintTextColor: ColorConstants.black21,
                    fontSize: 14,
                    verticalGap: 14,
                    cornerRadius: 4,
                    hintTextString: "Search",
                    borderWidth: 0,
                    borderColor: ColorConstants.black0,
                    focusColor: ColorConstants.black0,
                    fontWeight: FontWeight.w400,
                    inputType: InputType.Text,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    onChange: (val) {},
                  ),
                ),
                const SizedBox(
                  height: 17,
                ),
                const Divider(
                  color: ColorConstants.black19,
                  height: 1,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0, right: 18.0, top: 10),
                  child: Row(
                    children: [
                      RSVGIcon(
                        imageName: "database_icon",
                        imagePath: "svg",
                        height: 28.0,
                        width: 28.0,
                        color: ColorConstants.white13, // Custom icon color
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          child: RText(
                            text: "Tables",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                              color: ColorConstants.white14, // Custom text color
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left:10.0),
                        child: InkWell(
                          onTap: (){
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return CreateTablePopup(
                                  onTap: (value) {

                                  },
                                );
                              },
                            );
                          },
                          child: RContainer(
                            width: 116,
                            decoration: BoxDecoration(
                              color: ColorConstants.information0,
                              borderRadius: BorderRadius.all(Radius.circular(4.0)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 12.0, right: 12.0, top:8.0, bottom: 8.0),
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    RSVGIcon(
                                      imageName: "plus",
                                      imagePath: "svg",
                                      color: ColorConstants.white,
                                      height: 22,
                                      width: 22,
                                    ),
                                    SizedBox(width: 5.0,),
                                    RText(
                                      text: "Add Table",
                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: ColorConstants.white,
                                      ),
                                    ),

                                  ]

                              ),
                            ),
                          ),
                        ),

                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Divider(
                  color: ColorConstants.black19,
                  height: 1,
                ),

                BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) => previous.isFetchingData != current.isFetchingData,
                    builder: (context,state) {
                      if (state.isFetchingData == true) {
                        return Container();
                      } else if (state.databaseModel!=null) {
                        var data = state.databaseModel!;
                        databases = List.from(data);  // Directly assign without fromJson
                        filteredDatabasesNotifier.value = List.from(databases);
                        searchController.addListener(_filterSearchResults);
                        return Expanded(
                          child: ValueListenableBuilder<List<DatabaseModel>>(
                            valueListenable: filteredDatabasesNotifier,
                            builder: (context, filteredDatabases, _) {
                              return ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: filteredDatabases.length,
                                itemBuilder: (context, index) {
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left:11.0, right:11.0),
                                        child: _buildCustomExpansionTile(filteredDatabases[index], index, filteredDatabases[index],filteredDatabases),
                                      ),
                                      const Divider(
                                        color: ColorConstants.black19,
                                        height: 1,
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          ),
                        );
                      } else if (state.errorMessage!=null) {
                        return Container();
                      } else {
                        return Container();
                      }
                    }
                ),


              ],
            ),
          ),
        ),
      ],
    );
  }


  Widget _buildCustomExpansionTile(DatabaseModel node, int index, DatabaseModel parentNode, List<DatabaseModel> rawFilterDatabase) {
    if (node.json != null && node.json!.isNotEmpty) {
      return BlocBuilder<HomeBloc, HomeState>(
          buildWhen: (previous, current) =>
          previous.expandedNodes != current.expandedNodes,
          builder: (context, state) {
            bool isExpanded = state.expandedNodes[node.id] ?? false;
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 5.0),

              child: Column(
                children: [
                  // Header Row with Custom Icon and Title
                  BlocBuilder<HomeBloc, HomeState>(
                      buildWhen: (previous, current) =>
                      previous.selectedSchemaTableModel != current.selectedSchemaTableModel || previous.selectedRowId != current.selectedRowId,
                      builder: (context, selectedState) {
                        int? selectedTableId=-1;
                        if(selectedState.selectedSchemaTableModel!=null){
                          selectedTableId= selectedState.selectedSchemaTableModel!.id ??-1;
                        }
                        int? selectedRowId = selectedState.selectedRowId??-1;
                        return Container(
                          decoration: BoxDecoration(
                            color: selectedTableId == node.id ? ColorConstants.black27 : ColorConstants.transparent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  for(int i=0; i<rawFilterDatabase.length; i++){
                                    if(rawFilterDatabase[i].json!=null){
                                      for(int j=0; j<rawFilterDatabase[i].json!.length; j++){
                                        BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                      }
                                    }
                                  }
                                  BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                                },
                                child: RSVGIcon(
                                  imageName: node.icon,
                                  imagePath: "svg",
                                  height: 28.0,
                                  width: 28.0,
                                  color: ColorConstants.white13, // Custom icon color
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    for(int i=0; i<rawFilterDatabase.length; i++){
                                      if(rawFilterDatabase[i].json!=null){
                                        for(int j=0; j<rawFilterDatabase[i].json!.length; j++){
                                          BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                        }
                                      }
                                    }
                                    BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                                  },
                                  child: Container(
                                    child: RText(
                                      text: node.name!,
                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        color: ColorConstants.white12, // Custom text color
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // Custom Arrow for Expanding/Collapsing
                              InkWell(
                                onTap: () {
                                  // isExpandedNotifier.value = !isExpanded;
                                  context.read<HomeBloc>().add(ToggleExpansionEvent(node.id!));
                                },
                                child: Icon(
                                  isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right,
                                  color: ColorConstants.white13,
                                  size: 24.0, // Custom arrow size
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                  ),
                  // Animated Expansion of Sub-items
                  AnimatedCrossFade(
                    firstChild: Container(), // Empty when collapsed
                    secondChild: Column(
                      children: <Widget>[
                        for (var i = 0; i < node.json!.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0),
                            child: _buildCustomExpansionTile(node.json![i],i, node, rawFilterDatabase),
                          ),
                      ],
                    ),
                    crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 300), // Custom animation duration
                  ),
                ],
              ),
            );
          }
      );
    } else {
      // For non-expandable ListTile
      return BlocBuilder<HomeBloc, HomeState>(
          buildWhen: (previous, current) =>
          previous.selectedSchemaTableModel != current.selectedSchemaTableModel || previous.selectedRowId != current.selectedRowId,
          builder: (context, selectedState) {
            int? selectedTableId=-1;
            if(selectedState.selectedSchemaTableModel!=null){
              selectedTableId= selectedState.selectedSchemaTableModel!.id ??-1;
            }
            print("rawFilterDatabase::${selectedState.selectedRowId}");
            int? selectedRowId = selectedState.selectedRowId??-1;
            return node.type == "table_name" ?
            InkWell(
              onTap: () {
                for(int i=0; i<rawFilterDatabase.length; i++){
                  if(rawFilterDatabase[i].json!=null){
                    for(int j=0; j<rawFilterDatabase[i].json!.length; j++){
                      BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                    }
                  }
                }
                BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 5.0),
                decoration: BoxDecoration(
                  color: selectedTableId == node.id ? ColorConstants.black27 : ColorConstants.transparent,
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                child: Row(
                  children: [
                    RSVGIcon(
                      imageName: node.icon,
                      imagePath: "svg",
                      height: 28.0,
                      width: 28.0,
                      color: ColorConstants.white13, // Custom icon color
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RText(
                        text: node.name!,
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                          color: ColorConstants.white12, // Custom text color
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ):
            InkWell(
              onTap: () {
                print("nodeName::${parentNode.name}");
                BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(node.id, parentNode));

              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 5.0),
                decoration: BoxDecoration(
                  color: selectedRowId == node.id ? ColorConstants.black27 : ColorConstants.transparent,
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                child: Row(
                  children: [
                    RSVGIcon(
                      imageName: node.icon,
                      imagePath: "svg",
                      height: 28.0,
                      width: 28.0,
                      color: ColorConstants.white13, // Custom icon color
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RText(
                        text: node.name!,
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                          color: ColorConstants.white12, // Custom text color
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            );
          }
      );
    }
  }

}


