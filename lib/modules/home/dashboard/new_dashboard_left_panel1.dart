import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

import '../common_screen/hex_color.dart';

import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

import '../common_screen/hex_color.dart';

ValueNotifier<int> selectedItemId = ValueNotifier<int>(-1);
class NewDashboardLeftPanel1 extends StatefulWidget {
  final Function(bool isCreateTable)? onCreateTable;

  const NewDashboardLeftPanel1({super.key,this.onTileTapped, this.onCreateTable});

  final void Function(String?,String?, DatabaseModel, bool)? onTileTapped;

  @override
  State<NewDashboardLeftPanel1> createState() => _NewDashboardLeftPanel1State();
}

class _NewDashboardLeftPanel1State extends State<NewDashboardLeftPanel1> {
  HomeBloc? homeBloc;
  ValueNotifier<List<DatabaseModel>> filteredDatabasesNotifier = ValueNotifier<List<DatabaseModel>>([]);
  TextEditingController searchController = TextEditingController();
  List<DatabaseModel> databases = [];
  OverlayEntry? overlayColumnMenu;
  OverlayEntry? overlayTableMenu;
  OverlayEntry? overlayColorTag;
  Offset mouseOffset = Offset.zero;
  Offset tableMenuMouseOffset = Offset.zero;
  Offset colorTagMouseOffset = Offset.zero;
  final ScrollController _scrollController = ScrollController();
  List<String> tableMenuArray = ['Add Column', 'Add Index', 'Add Comment', 'Duplicate Table','Delete Table'];


  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context);
    homeBloc?.add(GetDatabaseEvent());
    _scrollController.addListener(_onScroll);
  }
  void _onScroll() {
    if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
      if (overlayColumnMenu != null) {
        if (overlayColumnMenu!.mounted) {
          overlayColumnMenu!.remove();
        }
      }
      if (overlayTableMenu != null) {
        if (overlayTableMenu!.mounted) {
          overlayTableMenu!.remove();
        }
      }
      if (overlayColorTag != null) {
        if (overlayColorTag!.mounted) {
          overlayColorTag!.remove();
        }
      }
    } else if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
      if (overlayColumnMenu != null) {
        if (overlayColumnMenu!.mounted) {
          overlayColumnMenu!.remove();
        }
      }
      if (overlayTableMenu != null) {
        if (overlayTableMenu!.mounted) {
          overlayTableMenu!.remove();
        }
      }
      if (overlayColorTag != null) {
        if (overlayColorTag!.mounted) {
          overlayColorTag!.remove();
        }
      }
    }
  }

  @override
  void dispose() {
    searchController.removeListener(_filterSearchResults);  // Clean up listener
    filteredDatabasesNotifier.dispose();

    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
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
                        child: RContainerButton(
                          text: "Add Table",
                          height: 31, // Adjust as needed
                          bgColor: ColorConstants.information0,
                          color: ColorConstants.white,
                          borderRadius: 4.0,
                          isIconSvg: true,
                          svgIconLeft: RSVGIcon(
                            imageName: "plus",
                            imagePath: "svg",
                            color: ColorConstants.white,
                            height: 22,
                            width: 22,
                          ),
                          textStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            color: ColorConstants.white,
                          ),
                          onPressed: () {
                            widget.onCreateTable!(true);
                          },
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
                                controller: _scrollController,
                                padding: EdgeInsets.zero,
                                itemCount: filteredDatabases.length,
                                itemBuilder: (context, index) {
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left:11.0, right:11.0),
                                        child: Container(
                                            margin: const EdgeInsets.symmetric(vertical: 8.0),
                                            decoration: BoxDecoration(
                                              color:ColorConstants.black31,
                                              borderRadius: BorderRadius.circular(4),
                                              border: Border.all(
                                                color: ColorConstants.black32,  // Border color
                                                width: .5,          // Border width
                                              ),
                                            ),
                                            child: Column(
                                              children: [
                                                _buildCustomExpansionTile(filteredDatabases[index], index, filteredDatabases[index],filteredDatabases),
                                                BlocBuilder<HomeBloc, HomeState>(
                                                    buildWhen: (previous, current) =>
                                                    previous.expandedNodes != current.expandedNodes,
                                                    builder: (context, state) {
                                                      bool isExpanded = state.expandedNodes[filteredDatabases[index].id] ?? false;
                                                      return isExpanded?
                                                      filteredDatabases[index].indexes!.length>0?
                                                      Padding(
                                                          padding: const EdgeInsets.only(left:11.0, right:11.0),
                                                          child: Container(
                                                            margin: const EdgeInsets.symmetric(vertical: 8.0),
                                                            decoration: BoxDecoration(
                                                              color:ColorConstants.black,
                                                              borderRadius: BorderRadius.circular(4),
                                                              border: Border.all(
                                                                color: ColorConstants.black32,  // Border color
                                                                width: .5,          // Border width
                                                              ),
                                                            ),
                                                            child: Column(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Padding(
                                                                  padding: const EdgeInsets.only(left:8.0, right: 8.0),
                                                                  child: RText(
                                                                    text: "Indexes",
                                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w400,
                                                                      color: ColorConstants.white,
                                                                    ),
                                                                  ),
                                                                ),
                                                                ListView.builder(
                                                                  shrinkWrap: true, // Only takes up as much space as necessary
                                                                  itemCount: filteredDatabases[index].indexes!.length,
                                                                  itemBuilder: (context, index1) {
                                                                    return Column(
                                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        Padding(
                                                                          padding: const EdgeInsets.all(8.0),
                                                                          child: Column(
                                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                            children: [
                                                                              RInputText(
                                                                                readOnly: true,
                                                                                maxLines: 100,
                                                                                labelText: '',
                                                                                //controller: searchController,
                                                                                isEndContainerShow: true,
                                                                                height: 35,
                                                                                width: 275,
                                                                                textColor: ColorConstants.black21,
                                                                                color: ColorConstants.black4,
                                                                                contentPadding: const EdgeInsets.only(
                                                                                    left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                                                enabled: true,
                                                                                cursorColor: ColorConstants.black4,
                                                                                bgColor: ColorConstants.transparent,
                                                                                hintTextColor: ColorConstants.black21,
                                                                                fontSize: 12,
                                                                                verticalGap: 14,
                                                                                cornerRadius: 4,
                                                                                hintTextString: "Select Column",
                                                                                borderWidth: 0,
                                                                                borderColor: ColorConstants.white18,
                                                                                focusColor: ColorConstants.white18,
                                                                                fontWeight: FontWeight.w400,
                                                                                inputType: InputType.Text,
                                                                                isDropDownShow: false,
                                                                                inputTextSuffixShow: false,
                                                                                suffixIcon: MouseRegion(
                                                                                  onHover: (event) {
                                                                                    mouseOffset = event.position;
                                                                                  },
                                                                                  child: Padding(
                                                                                    padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                                                    child: InkWell(
                                                                                      onTap:(){
                                                                                        showColumnsOverlay(mouseOffset, filteredDatabases[index].json);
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
                                                                                onChange: (val) {

                                                                                },
                                                                                onTab: (){
                                                                                  print("OnTap>>>");

                                                                                },
                                                                              ),
                                                                              SizedBox(height:8.0),
                                                                              Row(
                                                                                mainAxisAlignment: MainAxisAlignment.end,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Container(
                                                                                    decoration: BoxDecoration(
                                                                                      //color: ColorConstants.black27,
                                                                                      borderRadius: BorderRadius.circular(4),
                                                                                      border: Border.all(
                                                                                        color: ColorConstants.black32,  // Border color
                                                                                        width: .5,          // Border width
                                                                                      ),
                                                                                    ),
                                                                                    child: Padding(
                                                                                      padding: const EdgeInsets.all(1.5),
                                                                                      child: RSVGIcon(
                                                                                        imageName: "column_id_icon",
                                                                                        imagePath: "svg",
                                                                                        height: 20.0,
                                                                                        width: 20.0,
                                                                                        color: ColorConstants.white13, // Custom icon color
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                  SizedBox(width:5.0),
                                                                                  Container(
                                                                                    decoration: BoxDecoration(
                                                                                      //color: ColorConstants.black27,
                                                                                      borderRadius: BorderRadius.circular(4),
                                                                                      border: Border.all(
                                                                                        color: ColorConstants.black32,  // Border color
                                                                                        width: .5,          // Border width
                                                                                      ),
                                                                                    ),
                                                                                    child: Padding(
                                                                                      padding: const EdgeInsets.all(4),
                                                                                      child: RSVGIcon(
                                                                                        imageName: "delete",
                                                                                        imagePath: "svg",
                                                                                        height: 14.0,
                                                                                        width: 14.0,
                                                                                        color: ColorConstants.white13, // Custom icon color
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                              SizedBox(height:8.0),

                                                                              if (index1 < filteredDatabases[index].indexes!.length - 1) // Show divider only if not last item
                                                                                const Divider(
                                                                                  color: ColorConstants.black19,
                                                                                  height: 1,
                                                                                ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    );
                                                                  },
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                      ): Container():
                                                      Container();
                                                    }
                                                ),

                                              ],
                                            )
                                        ),
                                      ),
                                      BlocBuilder<HomeBloc, HomeState>(
                                          buildWhen: (previous, current) =>
                                          previous.expandedNodes != current.expandedNodes,
                                          builder: (context, state) {
                                            bool isExpanded = state.expandedNodes[filteredDatabases[index].id] ?? false;
                                            return isExpanded && filteredDatabases[index].json != null && filteredDatabases[index].json!.isNotEmpty?
                                            Column(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.only(left:11.0, right:11.0),
                                                  child: Row(
                                                    children: [
                                                      RContainerButton(
                                                        text: "Add Index",
                                                        isLoading: false, // Set to true when you need loading
                                                        loadingWidget: SizedBox(
                                                          height: 20,
                                                          width: 20,
                                                          child: CircularProgressIndicator(
                                                            color: ColorConstants.white,
                                                            strokeWidth: 2,
                                                          ),
                                                        ),
                                                        height: 31, // Adjust as needed
                                                        borderRadius: 4,
                                                        borderWidth: 1,
                                                        focusedBorderColor: ColorConstants.white17, // Matches your RContainer border
                                                        bgColor: Colors.transparent, // Keep background transparent like RContainer
                                                        color: ColorConstants.white,
                                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          fontWeight: FontWeight.w700,
                                                          color: ColorConstants.white,
                                                        ),
                                                        onPressed: () {
                                                          print("Add Index Pressed");
                                                        },
                                                      ),
                                                      SizedBox(width: 5.0,),
                                                      RContainerButton(
                                                        text: "Add Column",
                                                        isLoading: false, // Set to true when you need loading
                                                        loadingWidget: SizedBox(
                                                          height: 20,
                                                          width: 20,
                                                          child: CircularProgressIndicator(
                                                            color: ColorConstants.white,
                                                            strokeWidth: 2,
                                                          ),
                                                        ),
                                                        height: 31, // Adjust as needed
                                                        borderRadius: 4,
                                                        borderWidth: 1,
                                                        focusedBorderColor: ColorConstants.white17, // Matches your RContainer border
                                                        bgColor: Colors.transparent, // Keep background transparent like RContainer
                                                        color: ColorConstants.white,
                                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          fontWeight: FontWeight.w700,
                                                          color: ColorConstants.white,
                                                        ),
                                                        onPressed: () {
                                                          print("Add Index Pressed");
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(height: 8.0,),
                                              ],
                                            ):
                                            Container();
                                          }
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
                        return Container(
                          decoration: BoxDecoration(
                            color: selectedTableId == node.id ? ColorConstants.white16 : ColorConstants.black27,
                            borderRadius: isExpanded?
                            BorderRadius.only(
                              topLeft: Radius.circular(4),   // Top-left corner rounded
                              topRight: Radius.circular(4),  // Top-right corner rounded
                            ):
                            BorderRadius.circular(4),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                          child: Row(
                            children: [
                              // Custom Arrow for Expanding/Collapsing
                              InkWell(
                                onTap: () {
                                  if (overlayColumnMenu != null) {
                                    if (overlayColumnMenu!.mounted) {
                                      overlayColumnMenu!.remove();
                                    }
                                  }
                                  context.read<HomeBloc>().add(ToggleExpansionEvent(node.id!));
                                  for(int i=0; i<rawFilterDatabase.length; i++){
                                    if(rawFilterDatabase[i].json!=null){
                                      for(int j=0; j<rawFilterDatabase[i].json!.length; j++){
                                        BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                      }
                                    }
                                  }
                                  BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                                },
                                child: Icon(
                                  isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
                                  color: ColorConstants.white13,
                                  size: 24.0, // Custom arrow size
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
                              selectedTableId == node.id ?
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(width:5.0),
                                  MouseRegion(
                                    onHover: (event) {
                                      colorTagMouseOffset = event.position;
                                    },
                                    child: InkWell(
                                      onTap:(){
                                        showColorTagOverlay(colorTagMouseOffset, tagColors,selectedTableId);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: ColorConstants.black27,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Padding(
                                            padding: const EdgeInsets.all(6),
                                            child: Image.asset("assets/icons/color_image.png",fit: BoxFit.cover,height: 12.0,width: 12.0,)
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width:5.0),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: ColorConstants.black27,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(6),
                                      child: RSVGIcon(
                                        imageName: "comment_image",
                                        imagePath: "svg",
                                        height: 12.0,
                                        width: 12.0,
                                        color: ColorConstants.white13, // Custom icon color
                                      ),
                                    ),
                                  ),
                                  SizedBox(width:8.0),
                                  MouseRegion(
                                    onHover: (event) {
                                      tableMenuMouseOffset = event.position;
                                    },
                                    child: InkWell(
                                      onTap:(){
                                        showTableMenuOverlay(tableMenuMouseOffset, tableMenuArray,selectedTableId);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: ColorConstants.transparent,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(left:4.0, top:4.0, bottom: 4.0),
                                          child: RSVGIcon(
                                            imageName: "vertical_dot",
                                            imagePath: "svg",
                                            height: 14.0,
                                            width: 5.0,
                                            color: ColorConstants.white13, // Custom icon color
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width:10.0),
                                ],
                              )
                                  :
                              Container()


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
                            padding: const EdgeInsets.only(left: 13.0, right:13.0),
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
    }
    else {
      // For non-expandable ListTile
      return BlocBuilder<HomeBloc, HomeState>(
          buildWhen: (previous, current) =>
          previous.expandedNodes != current.expandedNodes,
          builder: (context, state) {
            bool isExpanded = state.expandedNodes[node.id] ?? false;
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
                      decoration: BoxDecoration(
                        color: selectedTableId == node.id ? ColorConstants.white16 : ColorConstants.black27,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              context.read<HomeBloc>().add(ToggleExpansionEvent(node.id!));
                              for(int i=0; i<rawFilterDatabase.length; i++){
                                if(rawFilterDatabase[i].json!=null){
                                  for(int j=0; j<rawFilterDatabase[i].json!.length; j++){
                                    BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                  }
                                }
                              }
                              BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                            },
                            child: Icon(
                              isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
                              color: ColorConstants.white13,
                              size: 24.0, // Custom arrow size
                            ),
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
                          selectedTableId == node.id ?
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(width:5.0),
                              MouseRegion(
                                onHover: (event) {
                                  colorTagMouseOffset = event.position;
                                },
                                child: InkWell(
                                  onTap: (){
                                    showColorTagOverlay(colorTagMouseOffset, tagColors,selectedTableId);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: ColorConstants.black27,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Padding(
                                        padding: const EdgeInsets.all(6),
                                        child: Image.asset("assets/icons/color_image.png",fit: BoxFit.cover,height: 12.0,width: 12.0,)
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width:5.0),
                              Container(
                                decoration: BoxDecoration(
                                  color: ColorConstants.black27,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: RSVGIcon(
                                    imageName: "comment_image",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: ColorConstants.white13, // Custom icon color
                                  ),
                                ),
                              ),
                              SizedBox(width:8.0),
                              MouseRegion(
                                onHover: (event) {
                                  tableMenuMouseOffset = event.position;
                                },
                                child: InkWell(
                                  onTap:(){
                                    showTableMenuOverlay(tableMenuMouseOffset, tableMenuArray,selectedTableId);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: ColorConstants.transparent,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left:4.0, top:4.0, bottom: 4.0),
                                      child: RSVGIcon(
                                        imageName: "vertical_dot",
                                        imagePath: "svg",
                                        height: 14.0,
                                        width: 5.0,
                                        color: ColorConstants.white13, // Custom icon color
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                              :
                          Container()

                        ],
                      ),
                    ),
                  ):
                  InkWell(
                    onTap: () {
                       print("nodeName::${parentNode.name}");
                    BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(node.id, parentNode));

                    },
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 5.0),
                          decoration: BoxDecoration(
                            //color: selectedRowId == node.id ? ColorConstants.white16 : ColorConstants.transparent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(width:5.0),
                                  Container(
                                    decoration: BoxDecoration(
                                      //color: ColorConstants.black27,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: ColorConstants.black32,  // Border color
                                        width: .5,          // Border width
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 6.5, right: 6.5, top: 6.0, bottom: 6.0),
                                      child: RSVGIcon(
                                        imageName: "n_image",
                                        imagePath: "svg",
                                        height: 12.0,
                                        width: 12.0,
                                        color: ColorConstants.white13, // Custom icon color
                                      ),
                                    ),
                                  ),
                                  SizedBox(width:5.0),
                                  Container(
                                    decoration: BoxDecoration(
                                      //color: ColorConstants.black27,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: ColorConstants.black32,  // Border color
                                        width: .5,          // Border width
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(1.5),
                                      child: RSVGIcon(
                                        imageName: "column_id_icon",
                                        imagePath: "svg",
                                        height: 20.0,
                                        width: 20.0,
                                        color: ColorConstants.white13, // Custom icon color
                                      ),
                                    ),
                                  ),
                                  SizedBox(width:5.0),
                                  Container(
                                    decoration: BoxDecoration(
                                      //color: ColorConstants.black27,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: ColorConstants.black32,  // Border color
                                        width: .5,          // Border width
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: RSVGIcon(
                                        imageName: "delete",
                                        imagePath: "svg",
                                        height: 14.0,
                                        width: 14.0,
                                        color: ColorConstants.white13, // Custom icon color
                                      ),
                                    ),
                                  ),
                                  SizedBox(width:5.0),
                                  Container(
                                    decoration: BoxDecoration(
                                      //color: ColorConstants.black27,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: ColorConstants.black32,  // Border color
                                        width: .5,          // Border width
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 10.5, right: 10.5, top: 6.0, bottom: 6.0),
                                      child: RSVGIcon(
                                        imageName: "vertical_dot",
                                        imagePath: "svg",
                                        height: 12.0,
                                        width: 12.0,
                                        color: ColorConstants.white13, // Custom icon color
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height:8.0),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: RInputText(
                                      labelText: '',
                                      //controller: searchController,
                                      isEndContainerShow: true,
                                      height: 35,
                                      width: 275,
                                      textColor: ColorConstants.white,
                                      color: ColorConstants.black4,
                                      contentPadding: const EdgeInsets.only(
                                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                                      enabled: true,
                                      cursorColor: ColorConstants.black4,
                                      bgColor: ColorConstants.transparent,
                                      hintTextColor: ColorConstants.black21,
                                      fontSize: 12,
                                      verticalGap: 14,
                                      cornerRadius: 4,
                                      hintTextString: "Column Name",
                                      borderWidth: 0,
                                      borderColor: ColorConstants.white18,
                                      focusColor: selectedRowId == node.id?ColorConstants.white:ColorConstants.white18,
                                      fontWeight: FontWeight.w400,
                                      inputType: InputType.Text,
                                      isDropDownShow: false,
                                      inputTextSuffixShow: false,
                                      onChange: (val) {

                                      },
                                      onTab: (){
                                        print("nodeName::${parentNode.name}");
                                        BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(node.id, parentNode));
                                        print("OnTap>>>");
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 5,),
                                  Expanded(
                                    flex: 5,
                                    child: RInputText(
                                      labelText: '',
                                      //controller: searchController,
                                      isEndContainerShow: true,
                                      height: 35,
                                      width: 275,
                                      textColor: ColorConstants.black21,
                                      color: ColorConstants.black4,
                                      contentPadding: const EdgeInsets.only(
                                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                                      enabled: true,
                                      cursorColor: ColorConstants.black4,
                                      bgColor: ColorConstants.transparent,
                                      hintTextColor: ColorConstants.black21,
                                      fontSize: 12,
                                      verticalGap: 14,
                                      cornerRadius: 4,
                                      hintTextString: "Data Type",
                                      borderWidth: 0,
                                      borderColor: ColorConstants.white18,
                                      focusColor: selectedRowId == node.id?ColorConstants.white:ColorConstants.white18,
                                      fontWeight: FontWeight.w400,
                                      inputType: InputType.Text,
                                      isDropDownShow: false,
                                      inputTextSuffixShow: false,
                                      onChange: (val) {},
                                      onTab: (){
                                        print("nodeName::${parentNode.name}");
                                        BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(node.id, parentNode));
                                        print("OnTap>>>");
                                      },
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        const Divider(
                          color: ColorConstants.black19,
                          height: 1,
                        ),
                      ],
                    ),
                  );
                }
            );
          }
      );
    }
  }

  void showColumnsOverlay(Offset mouseOffset, List<DatabaseModel>? json) {
    ValueNotifier<Set<int>> selectedItemsNotifier = ValueNotifier<Set<int>>({});
    if (overlayColumnMenu != null) {
      if (overlayColumnMenu!.mounted) {
        overlayColumnMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 300; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = mouseOffset.dy;
    double adjustedLeft = mouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = mouseOffset.dy - 115 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = mouseOffset.dy;
    }


    overlayColumnMenu =
        CommonOverlay.showOverlay(
          context: context,
          top: adjustedTop,
          left: adjustedLeft,
          width: overlayWidth,
          minHeight: minHeight,
          maxHeight: maxHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: ColorConstants.black5,
          ),
          content: json != null
              ? Container(
            constraints: BoxConstraints(
              minHeight: minHeight, // Minimum height
              maxHeight: maxHeight, // Maximum height
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ValueListenableBuilder<Set<int>>(
                  valueListenable: selectedItemsNotifier,
                  builder: (context, selectedItems, child) {
                    return ListView.builder(
                      shrinkWrap: true, // Allows ListView to adapt to content size
                      padding: EdgeInsets.zero,
                      itemCount: json.length,
                      itemBuilder: (context, index) {
                        bool isSelected = selectedItems.contains(index);
                        return GestureDetector(
                          onTap: () {
                            final updatedSelection = Set<int>.from(selectedItems);
                            if (isSelected) {
                              updatedSelection.remove(index);
                            } else {
                              updatedSelection.add(index);
                            }
                            selectedItemsNotifier.value = updatedSelection;
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top:5.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? ColorConstants.white19
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                                child: Row(
                                  children: [
                                    isSelected?
                                    Container(
                                      height: 12.0,
                                      width: 12.0,
                                      child: RSVGIcon(
                                        imageName: "tick",
                                        imagePath: "svg",
                                        height: 12.0,
                                        width: 12.0,
                                        color: ColorConstants.white,
                                      ),
                                    ):
                                    Container(
                                      height: 12.0,
                                      width: 12.0,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: RText(
                                        text: "${json[index].name}",
                                        style: TextStyleTypography.typoNormalStyle12.copyWith(
                                          color: ColorConstants.white,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12,
                                          decoration: TextDecoration.none,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
            ),
          )
              : Container(),
          onClose: () {
            if (overlayColumnMenu != null) {
              if (overlayColumnMenu!.mounted) {
                overlayColumnMenu!.remove();
              }
            }
          },
        );
  }

  void showTableMenuOverlay(Offset tableMenuMouseOffset, List<String> tableMenuArray, int? selectedTableId) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);

    if (overlayTableMenu != null) {
      if (overlayTableMenu!.mounted) {
        overlayTableMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = tableMenuMouseOffset.dy;
    double adjustedLeft = tableMenuMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = tableMenuMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = tableMenuMouseOffset.dy;
    }

    overlayTableMenu =
        CommonOverlay.showOverlay(
          context: context,
          top: adjustedTop,
          left: adjustedLeft,
          width: overlayWidth,
          minHeight: minHeight,
          maxHeight: maxHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: ColorConstants.black5,
          ),
          content: Container(
            constraints: BoxConstraints(
              minHeight: minHeight, // Minimum height
              maxHeight: maxHeight, // Maximum height
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ValueListenableBuilder<int?>(
                valueListenable: selectedItemNotifier,
                builder: (context, selectedItem, child) {
                  return ListView.builder(
                    shrinkWrap: true, // Allows ListView to adapt to content size
                    padding: EdgeInsets.zero,
                    itemCount: tableMenuArray.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedItem == index;
                      return GestureDetector(
                        onTap: () {
                          if (isSelected) {
                            // Deselect if already selected (optional)
                            selectedItemNotifier.value = null;
                          } else {
                            selectedItemNotifier.value = index;
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(top: 5.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? ColorConstants.white19
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                              child: Row(
                                children: [
                                  isSelected
                                      ?
                                  Container(
                                    height: 12.0,
                                    width: 12.0,
                                    child: RSVGIcon(
                                      imageName: "tick",
                                      imagePath: "svg",
                                      height: 12.0,
                                      width: 12.0,
                                      color: ColorConstants.white,
                                    ),
                                  )
                                      : Container(
                                    height: 12.0,
                                    width: 12.0,
                                  ),
                                  const SizedBox(width: 8),
                                  RText(
                                    text: "${tableMenuArray[index]}",
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
                                      color: ColorConstants.white,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          onClose: () {
            if (overlayTableMenu != null) {
              if (overlayTableMenu!.mounted) {
                overlayTableMenu!.remove();
              }
            }
          },
        );
  }

  void showColorTagOverlay(Offset tableMenuMouseOffset, List<String> tableMenuArray, int? selectedTableId) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);

    if (overlayColorTag != null) {
      if (overlayColorTag!.mounted) {
        overlayColorTag!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 300; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = tableMenuMouseOffset.dy;
    double adjustedLeft = tableMenuMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = tableMenuMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = tableMenuMouseOffset.dy;
    }

    overlayColorTag =
        CommonOverlay.showOverlay(
          context: context,
          top: adjustedTop,
          left: adjustedLeft,
          width: overlayWidth,
          minHeight: minHeight,
          maxHeight: maxHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: ColorConstants.black5,
          ),
          content:  Container(
            constraints: BoxConstraints(
              minHeight: minHeight, // Minimum height
              maxHeight: maxHeight, // Maximum height
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ValueListenableBuilder<int?>(
                valueListenable: selectedItemNotifier,
                builder: (context, selectedItem, child) {
                  return Material(
                    color: ColorConstants.transparent,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                      child: Wrap(
                        spacing: 5,
                        runSpacing: 10,
                        children: [
                          for (int j = 0; j < tagColors.length; j++)
                            InkWell(
                              hoverColor: ColorConstants.transparent, // No hover effect
                              splashColor: ColorConstants.transparent, // Prevent ripple effect if needed
                              highlightColor: ColorConstants.transparent,
                              onTap: () {
                                selectedItemNotifier.value = j; // Update selected item
                              },
                              child: selectedItem == j?
                              Container(
                                height: 25, // Ensure same height
                                width: 25,  // Ensure same width
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: selectedItem == j
                                      ? Border.all(color: HexColor(tagColors[j]), width: 1) // Highlight selection
                                      : null,
                                ),
                                child: Container(
                                  height: 12, // Inner circle
                                  width: 12,
                                  decoration: BoxDecoration(
                                    color: HexColor(tagColors[j]),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ):
                              Container(
                                height: 25, // Ensure same height
                                width: 25,  // Ensure same width
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: Container(
                                  height: 18, // Inner circle
                                  width: 18,
                                  decoration: BoxDecoration(
                                    color: HexColor(tagColors[j]),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),

            ),
          ),
          onClose: () {
            if (overlayColorTag != null) {
              if (overlayColorTag!.mounted) {
                overlayColorTag!.remove();
              }
            }
            print("Overlay closed");
          },
        );
  }

}



