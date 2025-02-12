import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/r_widget/r_button.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';



class TableDetailScreen extends StatefulWidget {
  TableDetailScreen({
    super.key,
  });

  @override
  State<TableDetailScreen> createState() => _TableDetailScreenState();
}

class _TableDetailScreenState extends State<TableDetailScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late List<List<TextEditingController>> controllers;

  ValueNotifier<int> selectedIndex1 = ValueNotifier<int>(0);
  final List<String> tabs1 = ['tabler_icon_search', 'folder2', 'column_icon','folder_plus','folder_minus','back_refresh'];
  TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> data = [
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},
    {'actor_id': '100', 'first_name': 'John', 'last_name': 'Chase', 'last_created':"2024-03-21 10:05:46",'last_updated':"2024-03-21 10:05:46"},

  ];

  @override
  void initState() {
    super.initState();

    controllers = List.generate(data.length, (rowIndex) {
      return List.generate(data[rowIndex].length, (colIndex) {
        TextEditingController controller = TextEditingController(text: data[rowIndex].values.toList()[colIndex]);

        // Add listener to the controller
        controller.addListener(() {
          // When the text changes, update the data
          data[rowIndex][data[rowIndex].keys.toList()[colIndex]] = controller.text;
        });

        return controller;
      });
    });

  }

  @override
  void dispose() {
    super.dispose();
    for (var row in controllers) {
      for (var controller in row) {
        controller.dispose();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: ColorConstants.black20,
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            Expanded(
              child: RContainer(
                  color: ColorConstants.transparent,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    commonTableWidget(),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ]
                    ),
                  )
              ),
            ),
          ],
        ),
      ),
    );

  }



  Widget commonTableWidget() {
    return Container(
      color: ColorConstants.transparent,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.start,
              spacing: 10.0,
              runSpacing: 17.0,
              children: [
                RInputText(
                  labelText: '',
                  controller: searchController,
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                    child: RSVGIcon(
                      imageName: "icon_search",
                      imagePath: "svg",
                      height: 18.0,
                      width: 18.0,
                      color: ColorConstants.white,
                    ),
                  ),
                  suffixBoxContraints: const BoxConstraints(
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
                  bgColor: ColorConstants.black23,
                  hintTextColor: ColorConstants.black21,
                  fontSize: 14,
                  verticalGap: 14,
                  //cornerRadius: 4,
                  hintTextString: "Search",
                  borderWidth: 0,
                  borderColor: ColorConstants.black23,
                  focusColor: ColorConstants.black23,
                  fontWeight: FontWeight.w400,
                  inputType: InputType.Text,
                  isDropDownShow: false,
                  inputTextSuffixShow: false,
                  onChange: (val) {},
                ),
                RContainer(
                  height: 40,
                  decoration: BoxDecoration(
                    color: ColorConstants.black23,
                    //borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                    child: ScrollConfiguration(
                      behavior: MyCustomScrollBehavior(),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ...List.generate(tabs1.length, (index) {
                              return GestureDetector(
                                onTap: () {
                                  selectedIndex1.value = index;
                                },
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                    child: ValueListenableBuilder<int>(
                                      valueListenable: selectedIndex1,
                                      builder: (context, _selectedIndex1, child) {
                                        return _buildTabItem(
                                          tabs1[index],
                                          null,
                                          null,
                                          _selectedIndex1 == index,
                                        );
                                      },
                                    )


                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 19.0,),
            Container(
              decoration: BoxDecoration(
                color: ColorConstants.black18,
                borderRadius: BorderRadius.circular(4),
              ),
              child: tableWidget(),
            ),
            SizedBox(height: 24.0,),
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
            SizedBox(height: 18.0,),


          ],
        ),
      ),

    );
  }

  Widget tableWidget() {
    return ScrollConfiguration(
      behavior: MyCustomScrollBehavior(),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: ScrollConfiguration(
          behavior: MyCustomScrollBehavior(),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: MaterialStateColor.resolveWith((states) => ColorConstants.black30),
              dividerThickness: 0.00000000001,
              showBottomBorder: false,
              border: const TableBorder(
                verticalInside: BorderSide(
                  color: ColorConstants.black29, // Set divider color between columns
                  width: 0.5, // Thickness of the divider
                ),
              ),
              columns: data.first.keys.map((key) {
                return DataColumn(
                  label: RText(
                    text: key,
                    style: TextStyleTypography.typoNormalStyle16.copyWith(
                      fontWeight: FontWeight.w500,
                      color: ColorConstants.white15,
                    ),
                  ),
                );
              }).toList(),
              rows: data.asMap().entries.map((entry) {
                int rowIndex = entry.key;
                var row = entry.value;
                return DataRow(
                  color: MaterialStateProperty.resolveWith<Color?>((states) {
                    return rowIndex % 2 == 0 ? ColorConstants.black31 : ColorConstants.black30;
                  }),
                  cells: row.entries.map((rowEntry) {
                    int colIndex = row.keys.toList().indexOf(rowEntry.key);
                    return DataCell(
                      TextField(
                        controller: controllers[rowIndex][colIndex],
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: ColorConstants.black29,
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,  // Remove the underline
                        ),
                      ),
                    );
                  }).toList(),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem(String label,
      [String? counter, Color? color, bool isSelected = false]) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? ColorConstants.black28 : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          RSVGIcon(
            imageName: label,
            imagePath: "svg",
            height: 24.0,
            width: 24.0,
            color: ColorConstants.white13, // Custom icon color
          ),
        ],
      ),
    );
  }


}



