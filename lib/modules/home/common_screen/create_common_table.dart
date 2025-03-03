import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class CreateCommonTable extends StatefulWidget {
  final bool? isCreateTable;
  const CreateCommonTable({super.key, this.isCreateTable});

  @override
  State<CreateCommonTable> createState() => _CreateCommonTableState();
}

class _CreateCommonTableState extends State<CreateCommonTable> {
  final List<String> items = List.generate(6, (index) => "List item $index");
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.black0,
      ),
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height/3), // Set a max height
      child: ScrollConfiguration(
        behavior: MyCustomScrollBehavior(),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 23.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(items.length, (index) {
                return ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.only(left:17.0, right: 17.0,top: 23),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RText(
                                text: "Name",
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: ColorConstants.white,
                                ),
                              ),
                              SizedBox(height: 9,),
                              RInputText(
                                readOnly: false,
                                maxLines: 1,
                                labelText: '',
                                isEndContainerShow: true,
                                //height: 44,
                                width: 120,
                                textColor: ColorConstants.black34,
                                color: ColorConstants.black4,
                                contentPadding: const EdgeInsets.only(
                                    left: 4.0, top: 16.0, right: 4, bottom: 16),
                                enabled: true,
                                cursorColor: ColorConstants.black4,
                                bgColor: ColorConstants.transparent,
                                hintTextColor: ColorConstants.black34,
                                fontSize: 13,
                                verticalGap: 14,
                                cornerRadius: 8,
                                hintTextString: "Name",
                                borderWidth: 0,
                                borderColor: ColorConstants.white18,
                                focusColor: ColorConstants.white18,
                                fontWeight: FontWeight.w500,
                                inputType: InputType.Text,
                                isDropDownShow: false,
                                inputTextSuffixShow: false,
                              ),
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );


  }
}
