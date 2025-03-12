import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

import '../common_screen/hex_color.dart';



ValueNotifier<int> selectedItemId = ValueNotifier<int>(-1);
class NewDashboardLeftPanel extends StatefulWidget {
  final Function(bool isCreateTable)? onCreateTable;

  const NewDashboardLeftPanel({super.key,this.onTileTapped, this.onCreateTable});

  final void Function(String?,String?, DatabaseModel, bool)? onTileTapped;

  @override
  State<NewDashboardLeftPanel> createState() => _NewDashboardLeftPanelState();
}

class _NewDashboardLeftPanelState extends State<NewDashboardLeftPanel> {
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
  List<String> tableMenuArray = ['Edit', 'Rename', 'Copy', 'Drop'];
  List<String> columnMenuArray = ['Drop', 'Rename', 'Copy'];
  ValueNotifier<bool> isExpanded = ValueNotifier<bool>(false);
  final Map<int, GlobalKey> itemKeys = {};
  final Map<int, GlobalKey> subItemKeys = {};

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
        overlayColumnMenu = null;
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
        overlayColumnMenu = null;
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
          child: GestureDetector(
            onTap: (){
              if (overlayColumnMenu != null) {
                if (overlayColumnMenu!.mounted) {
                  overlayColumnMenu!.remove();
                }
                overlayColumnMenu = null;
              }
            },
            child: RContainer(
              height: MediaQuery.of(context).size.height,
              bgColor: Theme.of(context).backgroundColor,
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1.0,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Visibility(
                    visible: false,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 11.0, right: 11.0, top: 23),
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
                            color: ColorConstants.black22,
                          ),
                        ),
                        prefixBoxContraints: const BoxConstraints(
                          minWidth: 24,
                          minHeight: 24,
                        ),
                        isEndContainerShow: true,
                        height: 40,
                        width: 275,
                        textColor: ColorConstants.black22,
                        color: ColorConstants.black4,
                        contentPadding: const EdgeInsets.only(
                            left: 14.0, top: 4.0, right: 14, bottom: 4),
                        enabled: true,
                        cursorColor: ColorConstants.black4,
                        bgColor: ColorConstants.black11,
                        hintTextColor: ColorConstants.black22,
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
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 11.0, right: 11.0,),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                            child: RSVGIcon(
                              imageName: "schema_icon",
                              imagePath: "svg",
                              height: 18.0,
                              width: 18.0,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              child: RText(
                                text: "Schema",
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  color: Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              isExpanded.value = !isExpanded.value;
                            },
                            child: ValueListenableBuilder<bool>(
                              valueListenable: isExpanded,
                              builder: (context,currentValue,_) {
                                return Icon(
                                  currentValue ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                  color: Theme.of(context).colorScheme.onPrimary,
                                  size: 24.0, // Custom arrow size
                                );
                              }
                            ),
                          ),
                          const SizedBox(width: 12),


                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  Expanded(
                    child: ValueListenableBuilder<bool>(
                        valueListenable: isExpanded,
                        builder: (context,currentValue,_) {
                          return AnimatedCrossFade(
                            crossFadeState: currentValue==true ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                            duration: const Duration(milliseconds: 300),
                            firstChild: Container(),
                            secondChild: Container(
                              constraints: BoxConstraints(
                                maxHeight: MediaQuery.of(context).size.height * 0.8, // Adjust as needed
                              ),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 18.0, right: 18.0),
                                    child: Row(
                                      children: [
                                        RSVGIcon(
                                          imageName: "database_icon",
                                          imagePath: "svg",
                                          height: 28.0,
                                          width: 28.0,
                                          color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                        ),
                                        const SizedBox(
                                          width: 6,
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: RText(
                                              text: "Database Name",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 33.0, right: 8.0),
                                    child: Row(
                                      children: [
                                        RSVGIcon(
                                          imageName: "tables_icon",
                                          imagePath: "svg",
                                          height: 17.0,
                                          width: 17.0,
                                          color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: RText(
                                              text: "Tables",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                color: AppThemes.commonExpansionTileTextColor, // Custom text color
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
                                            bgColor: ColorConstants.transparent,
                                            color: ColorConstants.transparent,
                                            borderRadius: 4.0,
                                            isIconSvg: true,
                                            svgIconLeft: RSVGIcon(
                                              imageName: "plus",
                                              imagePath: "svg",
                                              color: AppThemes.commonAddTableTextColor,
                                              height: 22,
                                              width: 22,
                                            ),
                                            textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                              fontWeight: FontWeight.w700,
                                              color: AppThemes.commonAddTableTextColor,
                                            ),
                                            onPressed: () {
                                              widget.onCreateTable!(true);
                                              if (overlayColumnMenu != null) {
                                                if (overlayColumnMenu!.mounted) {
                                                  overlayColumnMenu!.remove();
                                                }
                                                overlayColumnMenu = null;
                                              }
                                            },
                                          ),

                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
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
                                                    int itemId = filteredDatabases[index].id!; // Use unique ID

                                                    // Assign GlobalKey for main items
                                                    itemKeys.putIfAbsent(itemId, () => GlobalKey());

                                                    return Column(
                                                      key: itemKeys[itemId],
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(left:11.0, right:11.0),
                                                          child: Container(
                                                              margin: const EdgeInsets.symmetric(vertical: 2.0),
                                                              decoration: BoxDecoration(
                                                                color:ColorConstants.transparent,
                                                                borderRadius: BorderRadius.circular(4),
                                                              ),
                                                              child: Column(
                                                                children: [
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(left:20.0),
                                                                    child: _buildCustomExpansionTile(filteredDatabases[index], index, filteredDatabases[index],filteredDatabases),
                                                                  ),
                                                                ],
                                                              )
                                                          ),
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

                          );
                        }
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ],
    );
  }


  Widget _buildCustomExpansionTile(DatabaseModel node, int index, DatabaseModel parentNode, List<DatabaseModel> rawFilterDatabase) {
    if (node.json != null && node.json!.isNotEmpty) {
      return BlocBuilder<HomeBloc,HomeState>(
          buildWhen: (previous, current) =>
          previous.hoverNodes != current.hoverNodes,
          builder: (context,states) {
            bool isHovered = states.hoverNodes![node.id] ?? false;
          return BlocBuilder<HomeBloc, HomeState>(
              buildWhen: (previous, current) =>
              previous.expandedNodes != current.expandedNodes,
              builder: (context, state) {
                bool isExpanded = state.expandedNodes[node.id] ?? false;
                subItemKeys.putIfAbsent(node.id!, () => GlobalKey());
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
                            return MouseRegion(
                              onEnter: (event){
                                context.read<HomeBloc>().add(HoverNodeEvent(node.id!, true));
                              },
                              onExit: (event){
                                context.read<HomeBloc>().add(HoverNodeEvent(node.id!, false));
                              },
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
                                  if (overlayColumnMenu != null) {
                                    if (overlayColumnMenu!.mounted) {
                                      overlayColumnMenu!.remove();
                                    }
                                    overlayColumnMenu = null;
                                  }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isHovered?Theme.of(context).colorScheme.surface : selectedTableId == node.id ? Theme.of(context).colorScheme.surface : ColorConstants.transparent,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                                  child: Row(
                                    children: [
                                      RSVGIcon(
                                        imageName: "tablename_icon",
                                        imagePath: "svg",
                                        height: 28.0,
                                        width: 28.0,
                                        color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Container(
                                              child: RText(
                                                text: node.name!,
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Padding(
                                              padding: const EdgeInsets.only(top:4.0),
                                              child: RSVGIcon(
                                                imageName: "dot",
                                                imagePath: "svg",
                                                height: 5.0,
                                                width: 5.0,
                                                color: AppThemes.commonTableColor, // Custom icon color
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      isHovered?
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              if (overlayColumnMenu != null) {
                                                if (overlayColumnMenu!.mounted) {
                                                  overlayColumnMenu!.remove();
                                                }
                                                overlayColumnMenu = null;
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
                                              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                              color: AppThemes.commonExpansionTileTextColor,
                                              size: 24.0, // Custom arrow size
                                            ),
                                          ),
                                          SizedBox(width:5.0),
                                          MouseRegion(
                                            onHover: (event) {
                                              tableMenuMouseOffset = event.position;
                                            },
                                            child: InkWell(
                                              onTap:(){
                                                _showCustomPopupMenu(context, subItemKeys[node.id!]);
                                              },
                                              child: Container(
                                                key: subItemKeys[node.id!],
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
                                                    color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width:5.0),
                                        ],
                                      ):
                                      selectedTableId == node.id ?
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              if (overlayColumnMenu != null) {
                                                if (overlayColumnMenu!.mounted) {
                                                  overlayColumnMenu!.remove();
                                                }
                                                overlayColumnMenu = null;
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
                                              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                              color: AppThemes.commonExpansionTileTextColor,
                                              size: 24.0, // Custom arrow size
                                            ),
                                          ),
                                          SizedBox(width:5.0),
                                          MouseRegion(
                                            onHover: (event) {
                                              tableMenuMouseOffset = event.position;
                                            },
                                            child: InkWell(
                                              onTap:(){
                                                _showCustomPopupMenu(context, subItemKeys[node.id!]);
                                              },
                                              child: Container(
                                                key: subItemKeys[node.id!],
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
                                                    color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width:5.0),
                                        ],
                                      )
                                          :
                                      Container()


                                    ],
                                  ),
                                ),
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
                                padding: const EdgeInsets.only(left: 15.0,),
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
      );
    }
    else {
      // For non-expandable ListTile
      return BlocBuilder<HomeBloc,HomeState>(
          buildWhen: (previous, current) =>
          previous.hoverNodes != current.hoverNodes,
        builder: (context,states) {
            bool isHovered = states.hoverNodes[node.id] ?? false;
          return BlocBuilder<HomeBloc, HomeState>(
              buildWhen: (previous, current) =>
              previous.expandedNodes != current.expandedNodes,
              builder: (context, state) {
                bool isExpanded = state.expandedNodes[node.id] ?? false;
                subItemKeys.putIfAbsent(node.id!, () => GlobalKey());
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
                          if (overlayColumnMenu != null) {
                            if (overlayColumnMenu!.mounted) {
                              overlayColumnMenu!.remove();
                            }
                            overlayColumnMenu = null;
                          }
                          for(int i=0; i<rawFilterDatabase.length; i++){
                            if(rawFilterDatabase[i].json!=null){
                              for(int j=0; j<rawFilterDatabase[i].json!.length; j++){
                                BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                              }
                            }
                          }
                          BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                        },
                        child: MouseRegion(
                          onEnter: (event){
                            context.read<HomeBloc>().add(HoverNodeEvent(node.id!, true));
                          },
                          onExit: (event){
                            context.read<HomeBloc>().add(HoverNodeEvent(node.id!, false));
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isHovered?Theme.of(context).colorScheme.surface: selectedTableId == node.id ? Theme.of(context).colorScheme.surface : ColorConstants.transparent,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                            child: Row(
                              children: [
                                RSVGIcon(
                                  imageName: "tablename_icon",
                                  imagePath: "svg",
                                  height: 28.0,
                                  width: 28.0,
                                  color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Row(
                                    children: [
                                      RText(
                                        text: node.name!,
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                          color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Padding(
                                        padding: const EdgeInsets.only(top:4.0),
                                        child: RSVGIcon(
                                          imageName: "dot",
                                          imagePath: "svg",
                                          height: 5.0,
                                          width: 5.0,
                                          color: AppThemes.commonTableColor, // Custom icon color
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                isHovered?
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        if (overlayColumnMenu != null) {
                                          if (overlayColumnMenu!.mounted) {
                                            overlayColumnMenu!.remove();
                                          }
                                          overlayColumnMenu = null;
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
                                        isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                        color: AppThemes.commonExpansionTileTextColor,
                                        size: 24.0, // Custom arrow size
                                      ),
                                    ),
                                    SizedBox(width:5.0),
                                    MouseRegion(
                                      onHover: (event) {
                                        tableMenuMouseOffset = event.position;
                                      },
                                      child: InkWell(
                                        onTap:(){
                                          _showCustomPopupMenu(context, subItemKeys[node.id!]);
                                        },
                                        child: Container(
                                          key: subItemKeys[node.id!],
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
                                              color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width:5.0),
                                  ],
                                ):
                                selectedTableId == node.id ?
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        if (overlayColumnMenu != null) {
                                          if (overlayColumnMenu!.mounted) {
                                            overlayColumnMenu!.remove();
                                          }
                                          overlayColumnMenu = null;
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
                                        color: AppThemes.commonExpansionTileTextColor,
                                        size: 24.0, // Custom arrow size
                                      ),
                                    ),
                                    SizedBox(width:5.0),
                                    MouseRegion(
                                      onHover: (event) {
                                        tableMenuMouseOffset = event.position;
                                      },
                                      child: InkWell(
                                        onTap:(){
                                          _showCustomPopupMenu(context, subItemKeys[node.id!]);
                                        },
                                        child: Container(
                                          key: subItemKeys[node.id!],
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
                                              color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width:5.0),
                                  ],
                                )
                                    :
                                Container()

                              ],
                            ),
                          ),
                        ),
                      ):
                      InkWell(
                        onTap: () {
                          if (overlayColumnMenu != null) {
                            if (overlayColumnMenu!.mounted) {
                              overlayColumnMenu!.remove();
                            }
                            overlayColumnMenu = null;
                          }
                           print("nodeName::${parentNode.name}");
                        BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(node.id, parentNode));

                        },
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 2.0),
                              decoration: BoxDecoration(
                                //color: selectedRowId == node.id ? ColorConstants.white16 : ColorConstants.transparent,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              //padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0.0),
                              child: Column(
                                children: [
                                  MouseRegion(
                                    onEnter: (event){
                                      context.read<HomeBloc>().add(HoverNodeEvent(node.id!, true));
                                    },
                                    onExit: (event){
                                      context.read<HomeBloc>().add(HoverNodeEvent(node.id!, false));
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: isHovered?Theme.of(context).colorScheme.surface: selectedRowId == node.id ? Theme.of(context).colorScheme.surface : ColorConstants.transparent,
                                        borderRadius: isExpanded?
                                        BorderRadius.only(
                                          topLeft: Radius.circular(4),   // Top-left corner rounded
                                          topRight: Radius.circular(4),  // Top-right corner rounded
                                        ):
                                        BorderRadius.circular(4),
                                      ),
                                      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                                      child: Row(
                                        children: [

                                          RSVGIcon(
                                            imageName: "column_icon",
                                            imagePath: "svg",
                                            height: 28.0,
                                            width: 28.0,
                                            color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Container(
                                              child: RText(
                                                text: node.name!+" (varchar)",
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ),

                                          isHovered?
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              SizedBox(width:5.0),
                                              RSVGIcon(
                                                imageName: "column_id_icon",
                                                imagePath: "svg",
                                                height: 24.0,
                                                width: 24.0,
                                                color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                              ),
                                              RSVGIcon(
                                                imageName: "star",
                                                imagePath: "svg",
                                                height: 21.0,
                                                width: 21.0,
                                                color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                              ),
                                              SizedBox(width:5.0),
                                              RSVGIcon(
                                                imageName: "n_image",
                                                imagePath: "svg",
                                                height: 14.0,
                                                width: 14.0,
                                                color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                              ),
                                              SizedBox(width:8.0),
                                              MouseRegion(
                                                onHover: (event) {
                                                  tableMenuMouseOffset = event.position;
                                                },
                                                child: InkWell(
                                                  onTap:(){
                                                    _showCustomColumnPopupMenu(context, subItemKeys[node.id!]);
                                                  },
                                                  child: Container(
                                                    key: subItemKeys[node.id!],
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
                                                        width: 8.0,
                                                        color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width:5.0),
                                            ],
                                          ):
                                          selectedRowId == node.id ?
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              SizedBox(width:5.0),
                                              RSVGIcon(
                                                imageName: "column_id_icon",
                                                imagePath: "svg",
                                                height: 24.0,
                                                width: 24.0,
                                                color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                              ),
                                              RSVGIcon(
                                                imageName: "star",
                                                imagePath: "svg",
                                                height: 21.0,
                                                width: 21.0,
                                                color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                              ),
                                              SizedBox(width:5.0),
                                              RSVGIcon(
                                                imageName: "n_image",
                                                imagePath: "svg",
                                                height: 14.0,
                                                width: 14.0,
                                                color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                              ),
                                              SizedBox(width:8.0),
                                              MouseRegion(
                                                onHover: (event) {
                                                  tableMenuMouseOffset = event.position;
                                                },
                                                child: InkWell(
                                                  onTap:(){
                                                    _showCustomColumnPopupMenu(context, subItemKeys[node.id!]);
                                                  },
                                                  child: Container(
                                                    key: subItemKeys[node.id!],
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
                                                        width: 8.0,
                                                        color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width:5.0),
                                            ],
                                          )
                                              :
                                          Container()

                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                );
              }
          );
        }
      );
    }
  }
  void _showCustomPopupMenu(
      BuildContext context, GlobalKey<State<StatefulWidget>>? subItemKey,

      ) {
    final GlobalKey _menuColumnKey = GlobalKey();
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    ValueNotifier<double> dynamicHeightNotifier = ValueNotifier<double>(0);
    /*int existingIndex = columnMenuArray.indexOf(numberColumnTextController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }*/
    if (overlayColumnMenu != null) {
      if (overlayColumnMenu!.mounted) {
        overlayColumnMenu!.remove();
      }
      overlayColumnMenu = null;
    }
    if (subItemKey!.currentContext == null) {
      return;
    }

    final RenderBox? renderBox = subItemKey!.currentContext!.findRenderObject() as RenderBox?;

    if (renderBox == null || !renderBox.attached) {
      return;
    }

    var offset = renderBox.localToGlobal(Offset.zero);
    double availableSpaceBelow = MediaQuery.of(context).size.height - offset.dy - renderBox.size.height;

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
                  right: offset.dx+(MediaQuery.of(context).size.width - 556),
                  top: offsetTop+8,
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
                                width: 257,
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
                                child: ValueListenableBuilder<int?>(
                                  valueListenable: selectedItemNotifier,
                                  builder: (context, selectedItem, child) {
                                    return Padding(
                                      padding: const EdgeInsets.only(top:13.0, bottom: 13.0),
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        // Allows ListView to adapt to content size
                                        padding: EdgeInsets.zero,
                                        itemCount: tableMenuArray.length,
                                        itemBuilder: (context, index) {
                                          bool isSelected = selectedItem == index;
                                          ValueNotifier<bool> isHoveredNotifier = ValueNotifier<bool>(false);
                                          return GestureDetector(
                                            onTap: () {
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
                                                        color: isHovered?
                                                        Theme.of(context).colorScheme.background : isSelected
                                                            ? Theme.of(context).colorScheme.background
                                                            : Colors.transparent,
                                                        //borderRadius: BorderRadius.circular(4),
                                                      ),
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(
                                                            vertical: 4.0, horizontal: 6.0),
                                                        child: Row(
                                                          children: [
                                                            isHovered? Container(
                                                              height: 12.0,
                                                              width: 12.0,
                                                              child: RSVGIcon(
                                                                imageName: "tick",
                                                                imagePath: "svg",
                                                                height: 12.0,
                                                                width: 12.0,
                                                                color: Theme.of(context).colorScheme.onPrimary,
                                                              ),
                                                            ):isSelected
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
                                                              text: "${tableMenuArray[index]}",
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
  void _showCustomColumnPopupMenu(
      BuildContext context, GlobalKey<State<StatefulWidget>>? subItemKey,

      ) {
    final GlobalKey _menuColumnKey = GlobalKey();
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    ValueNotifier<double> dynamicHeightNotifier = ValueNotifier<double>(0);
    /*int existingIndex = columnMenuArray.indexOf(numberColumnTextController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }*/
    if (overlayColumnMenu != null) {
      if (overlayColumnMenu!.mounted) {
        overlayColumnMenu!.remove();
      }
      overlayColumnMenu = null;
    }
    if (subItemKey!.currentContext == null) {
      return;
    }

    final RenderBox? renderBox = subItemKey!.currentContext!.findRenderObject() as RenderBox?;

    if (renderBox == null || !renderBox.attached) {
      return;
    }

    var offset = renderBox.localToGlobal(Offset.zero);
    double availableSpaceBelow = MediaQuery.of(context).size.height - offset.dy - renderBox.size.height;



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
                  right: offset.dx+(MediaQuery.of(context).size.width - 556),
                  top: offsetTop+8,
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
                                width: 242,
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
                                child: ValueListenableBuilder<int?>(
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
                                                      color: isHovered?
                                                          Theme.of(context).colorScheme.background : isSelected
                                                          ? Theme.of(context).colorScheme.background
                                                          : Colors.transparent,
                                                      //borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 4.0, horizontal: 6.0),
                                                      child: Row(
                                                        children: [
                                                          isHovered? Container(
                                                            height: 12.0,
                                                            width: 12.0,
                                                            child: RSVGIcon(
                                                              imageName: "tick",
                                                              imagePath: "svg",
                                                              height: 12.0,
                                                              width: 12.0,
                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                            ),
                                                          ):isSelected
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



