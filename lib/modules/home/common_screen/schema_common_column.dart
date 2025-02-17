import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/hover_dot_model.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

int endSchemaIndex = -1;
int endNodeIndex = -1;
Offset endLeftDotPosition = Offset.zero;
Offset endRightDotPosition = Offset.zero;

class SchemaCommonColumn extends StatefulWidget {
  final DatabaseModel? selectionSchemaTable;
  final int schemaIndex;
  final List<DatabaseModel>? allTable;
  final Function(Offset dotPosition, String dotType, int schemaIndex, int nodeIndex)? onDotPanStart;
  final Function(Offset dotPosition, String dotType, int schemaIndex, int nodeIndex)? onDotPanUpdate;
  final Function(String dotType, int schemaIndex, int nodeIndex, Offset leftDotPosition, Offset rightDotPosition,)? onDotPanEnd;
  final Function(String type, int index, Offset dotPosition)? onPanStart;
  final Function(String type, int index, Offset dotPosition)? onPanEnd;
  final Function(String dotType, int schemaIndex, int nodeIndex, Offset leftDotPosition, Offset rightDotPosition,)? onNodeTap;

  const SchemaCommonColumn({super.key, required this.selectionSchemaTable, this.onDotPanUpdate, this.onPanStart,
    this.onPanEnd, required this.schemaIndex, this.onDotPanEnd, this.onNodeTap, this.onDotPanStart, required this.allTable});


  @override
  State<SchemaCommonColumn> createState() => _SchemaCommonColumnState();
}

class _SchemaCommonColumnState extends State<SchemaCommonColumn> {
  ValueNotifier<int?> hoveredIndex = ValueNotifier<int?>(null);
  final Map<int, GlobalKey> rowKeys = {};
  final Map<int, GlobalKey> leftDotRowKeys = {};
  final Map<int, GlobalKey> rightDotRowKeys = {};
  OverlayEntry? overlayColumnFilter;
  Offset mouseOffset = Offset.zero;

  final ValueNotifier<HoverDotModel?> hoverOffsetNotifier = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
        buildWhen: (previous, current) =>
        previous.selectedSchemaTableModel != current.selectedSchemaTableModel || previous.selectedRowId != current.selectedRowId,
        builder: (context,state) {
          bool isSelected = state.selectedSchemaTableModel != null &&
              widget.selectionSchemaTable != null &&
              state.selectedSchemaTableModel!.id == widget.selectionSchemaTable!.id;

          return InkWell(
            onTap: (){
              for(int i=0; i<widget.allTable!.length; i++){
                if(widget.allTable![i].json!=null){
                  for(int j=0; j<widget.allTable![i].json!.length; j++){
                    BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, widget.allTable![i]));
                  }
                }
              }
              BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: widget.selectionSchemaTable));
            },
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 3.0),
                  child: Container(
                    width: 196,
                    decoration: BoxDecoration(
                      color: ColorConstants.black31,
                      border: isSelected
                          ?
                      Border.all(
                        color: ColorConstants.information0, // Border color
                        width: 2, // Border width
                      ): Border.all(
                        color: ColorConstants.white15, // Border color
                        width: 0.2, // Border width
                      ),
                      borderRadius: BorderRadius.circular(4), // Optional rounded corners
                    ),
                    child: Visibility(
                      visible: false,
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 3.0),
                              child: Container(
                                height: 45,
                                width: 196,
                                decoration: BoxDecoration(
                                    color: widget.selectionSchemaTable!.bg_color=="" || widget.selectionSchemaTable!.bg_color==null  ?ColorConstants.colorB310CA:hexToColor(widget.selectionSchemaTable!.bg_color.toString()),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4), // Top-left corner radius
                                      topRight: Radius.circular(4), // Top-right corner radius
                                    ),
                                    border: isSelected
                                        ? const Border(
                                        left: BorderSide(
                                          color: ColorConstants.information0,
                                          width: 2.0,
                                        ),
                                        right: BorderSide(
                                          color: ColorConstants.information0,
                                          width: 2.0,
                                        ),
                                        top: BorderSide(
                                          color: ColorConstants.information0,
                                          width: 2.0,
                                        )
                                    )
                                        :
                                    const Border(
                                        left: BorderSide(
                                          color: ColorConstants.white15,
                                          width: 0.2,
                                        ),
                                        right: BorderSide(
                                          color: ColorConstants.white15,
                                          width: 0.2,
                                        ),
                                        top: BorderSide(
                                          color: ColorConstants.white15,
                                          width: 0.2,
                                        )
                                    )
                                ),
                                child:  Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10.0, right: 10.0, top:6.0,bottom: 6.0),
                                    child: RText(
                                      text: "${widget.selectionSchemaTable!.name}",
                                      style: TextStyleTypography.typoNormalStyle16.copyWith(
                                        color: ColorConstants.white15, // Custom text color
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              color: ColorConstants.transparent,
                              width: 202,
                              child: ListView.builder(
                                shrinkWrap: true, // Only takes up as much space as necessary
                                itemCount: widget.selectionSchemaTable!.json!.length,
                                itemBuilder: (context, index) {
                                  final item = widget.selectionSchemaTable!.json![index];
                                  if (item.name == "") return SizedBox();

                                  return Container(
                                    height: 36,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top:6.0),
                                          child: Container(
                                            width: 8,
                                            height: 8,
                                            decoration: BoxDecoration(
                                              color: ColorConstants.transparent, // Dot color
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 5,),
                                        Expanded(
                                          child:  Container(
                                            decoration: BoxDecoration(
                                              color: ColorConstants.transparent,
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: Row(
                                              children: [
                                                RSVGIcon(
                                                  imageName: "${widget.selectionSchemaTable!.json![index].icon}",
                                                  imagePath: "svg",
                                                  height: 24.0,
                                                  width: 24.0,
                                                  color: ColorConstants.white13, // Custom icon color
                                                ),
                                                SizedBox(width: 10,),
                                                Expanded(
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(bottom: 2.0),
                                                    child: RText(
                                                      text: "${widget.selectionSchemaTable!.json![index].name}",
                                                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                        color: ColorConstants.white15, // Custom text color
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12,
                                                      ),
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 5,),
                                        Padding(
                                          padding: const EdgeInsets.only(top:6.0),
                                          child: Container(
                                            width: 8,
                                            height: 8,
                                            decoration: BoxDecoration(
                                              color: ColorConstants.transparent, // Dot color
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            widget.selectionSchemaTable!.indexes!.length>1?
                            Padding(
                              padding: const EdgeInsets.only(left: 11.0, bottom: 8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color:ColorConstants.black,
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: ColorConstants.black32,  // Border color
                                    width: .5,          // Border width
                                  ),
                                ),
                                width: 180,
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
                                    Padding(
                                      padding: const EdgeInsets.only(left:8.0, right: 8.0, bottom: 8.0),
                                      child: ListView.builder(
                                        shrinkWrap: true, // Only takes up as much space as necessary
                                        itemCount: widget.selectionSchemaTable!.indexes!.length,
                                        itemBuilder: (context, index) {
                                          final item = widget.selectionSchemaTable!.indexes![index];
                                          if (item.name == "") return SizedBox();
                                          return Padding(
                                            padding: const EdgeInsets.only(top:8.0),
                                            child: Container(
                                              height: 36,
                                              decoration: BoxDecoration(
                                                color: ColorConstants.transparent,
                                                borderRadius: BorderRadius.circular(4),
                                                border: Border.all(
                                                  color: ColorConstants.white18,  // Border color
                                                  width: .5,          // Border width
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  SizedBox(width: 5,),
                                                  Expanded(
                                                    child:  Row(
                                                      children: [
                                                        RSVGIcon(
                                                          imageName: "${widget.selectionSchemaTable!.indexes![index].icon}",
                                                          imagePath: "svg",
                                                          height: 24.0,
                                                          width: 24.0,
                                                          color: ColorConstants.white13, // Custom icon color
                                                        ),
                                                        SizedBox(width: 10,),
                                                        Expanded(
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(bottom: 2.0),
                                                            child: RText(
                                                              text: "${widget.selectionSchemaTable!.indexes![index].name}",
                                                              style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                color: ColorConstants.white15, // Custom text color
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 12,
                                                              ),
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width: 5,),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ):
                            Container()
                          ]
                      ),
                    ),
                  ),
                ),
                Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 3.0),
                        child: Container(
                          height: 45,
                          width: 196,
                          decoration: BoxDecoration(
                            color: widget.selectionSchemaTable!.bg_color=="" || widget.selectionSchemaTable!.bg_color==null  ?ColorConstants.colorB310CA:hexToColor(widget.selectionSchemaTable!.bg_color.toString()),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(4), // Top-left corner radius
                              topRight: Radius.circular(4), // Top-right corner radius
                            ),
                            border: isSelected
                                ? const Border(
                                    left: BorderSide(
                                      color: ColorConstants.information0,
                                      width: 2.0,
                                    ),
                                    right: BorderSide(
                                      color: ColorConstants.information0,
                                      width: 2.0,
                                    ),
                                    top: BorderSide(
                                      color: ColorConstants.information0,
                                      width: 2.0,
                                    )
                                  )
                                :
                                const Border(
                                  left: BorderSide(
                                    color: ColorConstants.white15,
                                    width: 0.2,
                                  ),
                                  right: BorderSide(
                                    color: ColorConstants.white15,
                                    width: 0.2,
                                  ),
                                  top: BorderSide(
                                    color: ColorConstants.white15,
                                    width: 0.2,
                                  )
                                )
                          ),
                          child:  Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10.0, right: 10.0, top:6.0,bottom: 6.0),
                              child: RText(
                                text: "${widget.selectionSchemaTable!.name}",
                                style: TextStyleTypography.typoNormalStyle16.copyWith(
                                  color: ColorConstants.white15, // Custom text color
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        color: ColorConstants.transparent,
                        width: 202,
                        child: ListView.builder(
                          shrinkWrap: true, // Only takes up as much space as necessary
                          itemCount: widget.selectionSchemaTable!.json!.length,
                          itemBuilder: (context, index) {
                            final item = widget.selectionSchemaTable!.json![index];
                            if (item.name == "") return SizedBox();
                            rowKeys[index] = GlobalKey();
                            leftDotRowKeys[index] = GlobalKey();
                            rightDotRowKeys[index] = GlobalKey();
                            return MouseRegion(
                              onEnter: (_) {
                                hoveredIndex.value = index;

                                // Get the row's global offset
                                final key = rowKeys[index];
                                if (key != null && key.currentContext != null) {
                                  final renderBox = key.currentContext!.findRenderObject() as RenderBox;
                                  final offset = renderBox.localToGlobal(Offset.zero);
                                  endSchemaIndex=widget.schemaIndex;
                                  endNodeIndex=index;
                                  endLeftDotPosition=Offset(offset.dx,offset.dy);
                                  endRightDotPosition=Offset(offset.dx+202,offset.dy);

                                }
                              },
                              onExit: (_){
                                hoveredIndex.value = null; // Reset hover index
                                endSchemaIndex = -1;
                                endNodeIndex = -1;
                                endLeftDotPosition = Offset.zero;
                                endRightDotPosition = Offset.zero;
                              },


                              child: ValueListenableBuilder<int?>(
                                valueListenable: hoveredIndex,
                                builder: (context, value, child) {
                                  bool isHovered = value == index;
                                  return InkWell(
                                    onTap: (){
                                      BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(widget.selectionSchemaTable!.json![index].id, widget.selectionSchemaTable));
                                      final key = rowKeys[index];
                                      if (key != null && key.currentContext != null) {
                                        final renderBox = key.currentContext!.findRenderObject() as RenderBox;
                                        final offset = renderBox.localToGlobal(Offset.zero);
                                        widget.onNodeTap!("both",widget.schemaIndex,index,Offset(offset.dx,offset.dy),Offset(offset.dx+202,offset.dy));
                                      }
                                    },
                                    child: Container(
                                      height: 36,
                                      child: Row(
                                        key: rowKeys[index],
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          isSelected || isHovered || (state.selectedRowId != null && state.selectedRowId == widget.selectionSchemaTable!.json![index].id) ?
                                          GestureDetector(
                                            onTap: (){
                                              BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(widget.selectionSchemaTable!.json![index].id, widget.selectionSchemaTable));
                                              final key = rowKeys[index];
                                              if (key != null && key.currentContext != null) {
                                                final renderBox = key.currentContext!.findRenderObject() as RenderBox;
                                                final offset = renderBox.localToGlobal(Offset.zero);
                                                widget.onNodeTap!("left",widget.schemaIndex,index,Offset(offset.dx,offset.dy),Offset(offset.dx+202,offset.dy));
                                              }
                                            },
                                            onPanStart: (details) {
                                              endSchemaIndex = -1;
                                              endNodeIndex = -1;
                                              endLeftDotPosition = Offset.zero;
                                              endRightDotPosition = Offset.zero;
                                              if(isSelected){
                                                if (widget.onDotPanStart != null) {
                                                  // Get global position of the dot
                                                  RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                  Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                  // Trigger the callback with the updated left position
                                                  widget.onDotPanStart!(globalPosition,"left", widget.schemaIndex, index);
                                                }
                                              }
                                            },
                                            onPanUpdate: (details) {
                                              if(isSelected){
                                                if (widget.onDotPanUpdate != null) {
                                                  // Get global position of the dot
                                                  RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                  Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                  // Trigger the callback with the updated left position
                                                  widget.onDotPanUpdate!(globalPosition,"left", widget.schemaIndex, index);
                                                }
                                              }
                                            },
                                            onPanEnd: (details) {
                                              if (widget.onDotPanEnd != null && endSchemaIndex != -1) {
                                                widget.onDotPanEnd!(
                                                  "draw",
                                                  endSchemaIndex,
                                                  endNodeIndex,
                                                  endLeftDotPosition,
                                                  endRightDotPosition,
                                                );
                                              }else{
                                                widget.onDotPanEnd!(
                                                  "clear",
                                                  endSchemaIndex,
                                                  endNodeIndex,
                                                  endLeftDotPosition,
                                                  endRightDotPosition,
                                                );
                                              }
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.only(top:6.0),
                                              child: Container(
                                                key:leftDotRowKeys[index],
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: ColorConstants.information0, // Dot color
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ),
                                          ):Padding(
                                            padding: const EdgeInsets.only(top:6.0),
                                            child: Container(
                                              width: 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: ColorConstants.transparent, // Dot color
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 5,),

                                          Expanded(
                                            child:  Container(
                                              decoration: BoxDecoration(
                                                color: isHovered || (state.selectedRowId != null && state.selectedRowId == widget.selectionSchemaTable!.json![index].id)?ColorConstants.gray667085:ColorConstants.transparent,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: "${widget.selectionSchemaTable!.json![index].icon}",
                                                    imagePath: "svg",
                                                    height: 24.0,
                                                    width: 24.0,
                                                    color: ColorConstants.white13, // Custom icon color
                                                  ),
                                                  SizedBox(width: 10,),
                                                  Expanded(
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(bottom: 2.0),
                                                      child: RText(
                                                        text: "${widget.selectionSchemaTable!.json![index].name}",
                                                        style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          color: ColorConstants.white15, // Custom text color
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),


                                          SizedBox(width: 5,),
                                          isSelected || isHovered || (state.selectedRowId != null && state.selectedRowId == widget.selectionSchemaTable!.json![index].id)?
                                          GestureDetector(
                                            onTap: (){
                                              BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(widget.selectionSchemaTable!.json![index].id, widget.selectionSchemaTable));
                                              final key = rowKeys[index];
                                              if (key != null && key.currentContext != null) {
                                                final renderBox = key.currentContext!.findRenderObject() as RenderBox;
                                                final offset = renderBox.localToGlobal(Offset.zero);
                                                widget.onNodeTap!("right",widget.schemaIndex,index,Offset(offset.dx,offset.dy),Offset(offset.dx+202,offset.dy));
                                              }
                                            },
                                            onPanUpdate: (details) {
                                              if(isSelected){
                                                if (widget.onDotPanUpdate != null) {
                                                  // Get global position of the dot
                                                  RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                  Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                  // Trigger the callback with the updated right position
                                                  widget.onDotPanUpdate!(globalPosition, "right", widget.schemaIndex, index);
                                                }
                                              }
                                            },

                                            onPanStart: (details) {
                                              endSchemaIndex = -1;
                                              endNodeIndex = -1;
                                              endLeftDotPosition = Offset.zero;
                                              endRightDotPosition = Offset.zero;
                                              if(isSelected){
                                                if (widget.onDotPanStart != null) {
                                                  // Get global position of the dot
                                                  RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                  Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                  // Trigger the callback with the updated left position
                                                  widget.onDotPanStart!(globalPosition,"right", widget.schemaIndex, index);
                                                }
                                              }
                                            },
                                            onPanEnd: (details) {
                                              if (widget.onDotPanEnd != null && endSchemaIndex != -1) {
                                                widget.onDotPanEnd!(
                                                  "draw",
                                                  endSchemaIndex,
                                                  endNodeIndex,
                                                  endLeftDotPosition,
                                                  endRightDotPosition,
                                                );
                                              }else{
                                                widget.onDotPanEnd!(
                                                  "clear",
                                                  endSchemaIndex,
                                                  endNodeIndex,
                                                  endLeftDotPosition,
                                                  endRightDotPosition,
                                                );
                                              }

                                            },

                                            child: Padding(
                                              padding: const EdgeInsets.only(top:6.0),
                                              child: Container(
                                                key:rightDotRowKeys[index],
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: ColorConstants.information0, // Dot color
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ),
                                          ):Padding(
                                            padding: const EdgeInsets.only(top:6.0),
                                            child: Container(
                                              width: 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: ColorConstants.transparent, // Dot color
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      widget.selectionSchemaTable!.indexes!.length>1?
                      Padding(
                        padding: const EdgeInsets.only(left: 11.0, bottom: 8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color:ColorConstants.black,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: ColorConstants.black32,  // Border color
                              width: .5,          // Border width
                            ),
                          ),
                          width: 180,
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
                              Padding(
                                padding: const EdgeInsets.only(left:8.0, right: 8.0, bottom: 8.0),
                                child: ListView.builder(
                                  shrinkWrap: true, // Only takes up as much space as necessary
                                  itemCount: widget.selectionSchemaTable!.indexes!.length,
                                  itemBuilder: (context, index) {
                                    final item = widget.selectionSchemaTable!.indexes![index];
                                    if (item.name == "") return SizedBox();
                                    return Padding(
                                      padding: const EdgeInsets.only(top:8.0),
                                      child: Container(
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: ColorConstants.transparent,
                                          borderRadius: BorderRadius.circular(4),
                                          border: Border.all(
                                            color: ColorConstants.white18,  // Border color
                                            width: .5,          // Border width
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            SizedBox(width: 5,),
                                            Expanded(
                                              child:  Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: "${widget.selectionSchemaTable!.indexes![index].icon}",
                                                    imagePath: "svg",
                                                    height: 24.0,
                                                    width: 24.0,
                                                    color: ColorConstants.white13, // Custom icon color
                                                  ),
                                                  SizedBox(width: 10,),
                                                  Expanded(
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(bottom: 2.0),
                                                      child: RText(
                                                        text: "${widget.selectionSchemaTable!.indexes![index].name}",
                                                        style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          color: ColorConstants.white15, // Custom text color
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width: 5,),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ):
                      Container()
                    ]
                ),
              ],
            ),
          );
        }
    );
  }
  Color hexToColor(String hexCode) {
    return Color(int.parse(hexCode.replaceFirst('#', '0xFF')));
  }



}
