import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class StructurePreviewSql extends StatefulWidget {
  const StructurePreviewSql({super.key,});

  @override
  State<StructurePreviewSql> createState() => _StructurePreviewSqlWidgetState();
}

class _StructurePreviewSqlWidgetState extends State<StructurePreviewSql> {
  final ValueNotifier<List<String>> itemsNotifier = ValueNotifier([]);
  @override
  void initState() {
    super.initState();
    final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
    final homeState = homeBloc.state;
    final data = List<Columns>.from(homeState.structureListMap[Constants.tableId] ?? []);
    // Extract list of strings (e.g., names)
    final List<String> columnNames = data.map((column) => column.name??"").toList();

    // Update notifier value
    itemsNotifier.value = columnNames;

    print("Data::$columnNames");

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
        //height: 400,
        width: 551,
        bgColor: AppThemes.color5,
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(35.0),
          child: Column(mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  RText(
                    text: "Preview SQL",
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
              SizedBox(height: 16,),
              Container(
                constraints: BoxConstraints(
                  maxHeight: 200,
                ),
                child: SingleChildScrollView(
                  child: SelectableText.rich(
                    QueryConstants.previewSQLController.buildTextSpan(
                      context: context,
                      style: TextStyle(fontSize: 14),
                      withComposing: false,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top:16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      HoverBuilder(
                        builder: (isHovered) {
                          return RContainerButton(
                            innerPadding: EdgeInsets.only(left: 10,right: 10),
                            text: "Go Back",
                            height: 30,
                            width: 95,
                            bgColor:  isHovered?AppThemes.blueHoverColor:AppThemes.appBlueColor,
                            borderRadius: 4.0,
                            isIconSvg: false,
                            svgIconLeft: Padding(
                              padding: const EdgeInsets.only(left:5.0),
                              child: RSVGIcon(
                                imageName: "contact_plus",
                                imagePath: "svg",
                                color: AppThemes.notificationCountColor,
                                height: 15,
                                width: 15,
                              ),
                            ),
                            textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppThemes.notificationCountColor,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          );
                        }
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
