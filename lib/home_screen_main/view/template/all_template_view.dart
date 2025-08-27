import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_button.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_image.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


///All Template view
class AllTemplatesView extends StatefulWidget {
  final bool? isRecentlyViewPage;

  const AllTemplatesView({
    super.key,
    required this.isRecentlyViewPage,
  });

  @override
  State<AllTemplatesView> createState() => _AllTemplatesViewViewState();
}

class _AllTemplatesViewViewState extends State<AllTemplatesView> {
  List<Map<String, dynamic>> templateList = [
    {
      "id": 101,
      "title": "Blank Page",
      "price": "Free",
    },
    {
      "id": 102,
      "title": "Landing Page",
      "price": "Free",
    },
    {
      "id": 103,
      "title": "Landing Page",
      "price": "18.00",
    },
    {
      "id": 104,
      "title": "Landing Page",
      "price": "Free",
    },
    {
      "id": 105,
      "title": "Landing Page",
      "price": "12.00",
    },
    {
      "id": 106,
      "title": "Landing Page",
      "price": "18.00",
    },
    {
      "id": 107,
      "title": "Landing Page",
      "price": "12.00",
    },
    {
      "id": 108,
      "title": "Landing Page",
      "price": "20.00",
    },
  ];

  @override
  Widget build(BuildContext context) {
   
    return SizedBox(
      height: (MediaQuery.sizeOf(context).height - 145).clamp(0.0, double.infinity),
      child: GridView.count(
        crossAxisCount: 4,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: (1 / 1.35),
        children: List.generate(templateList.length, (index) {
          return widget.isRecentlyViewPage!
              ? _existingTemplateWidget(
                  context,
                  templateList[index],
                )
              : templateList[index]['title'] == 'Blank Page'
                  ? _createNewTemplateWidget(
                      context,
                      templateList[index],
                    )
                  : _existingTemplateWidget(
                      context,
                      templateList[index],
                    );
        }),
      ),
    );
  }

  Widget _createNewTemplateWidget(BuildContext context, Map<String, dynamic> templateIem) => RContainer(
        borderRadius: 4.0,
        borderWidth: 2.0,
        borderColor: const Color(0xFFE4E4E4),
        bgColor: AppThemes.getCardColor(),
        child: RColumn(
          children: [
            Expanded(
              flex: 8,
              child: RContainer(
                bgColor: AppThemes.getCardColor(),
                borderRadius: 4.0,
                marginTop: 16,
                marginLeft: 16,
                marginRight: 16,
                child: Align(
                  alignment: Alignment.center,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: RButton(
                      text: 'Use this template',
                      onPressed: () {
                        CustomNavigationHelper.router.push(CustomNavigationHelper.editorViewPath);
                      },
                      bgColor: ColorConstants.information0,
                      color: Theme.of(context).colorScheme.onPrimary,
                      innerpaddingLeft: 14.0,
                      innerpaddingRight: 14.0,
                      alignment: Alignment.center,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: RContainer(
                    marginLeft: 16,
                    marginRight: 16,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: RText(
                              text: templateIem['title'],
                              style: TextStyleTypography.typoNormalStyle16.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: RContainer(
                                bgColor: AppThemes.getCardColor(),
                                borderRadius: 4,
                                child: RText(
                                  paddingTop: 2,
                                  paddingBottom: 2,
                                  paddingLeft: 8,
                                  paddingRight: 8,
                                  text: templateIem['price'],
                                  style: AppThemes.frontStyle12().copyWith(
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );

  Widget _existingTemplateWidget(BuildContext context, Map<String, dynamic> templateIem) {
    return HoverBuilder(
      builder: (isHover) {
        return GestureDetector(
          onTap: () {
            _showDialogView(context);
          },
          child: RContainer(
            borderRadius: 4.0,
            borderWidth: 2.0,
            decoration: isHover
                ? ShapeDecoration(
              color: AppThemes.getCardColor(),
              shape: RoundedRectangleBorder(
                side:  BorderSide(
                  color: Theme.of(context).colorScheme.onPrimary,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              shadows: const [
                BoxShadow(
                  color: Color(0x14101828),
                  blurRadius: 24,
                  offset: Offset(0, 20),
                  spreadRadius: -4,
                )
              ],
            )
                : ShapeDecoration(
              color: AppThemes.getCardColor(),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              // shadows: const [
              //   BoxShadow(
              //     color: Color(0x14101828),
              //     blurRadius: 24,
              //     offset: Offset(0, 20),
              //     spreadRadius: -4,
              //   )
              // ],
            ),
            borderColor: const Color(0xFFE4E4E4),
            child: RColumn(
              children: [
                Expanded(
                  flex: 8,
                  child: Stack(
                    children: [
                      RContainer(
                        width: MediaQuery.of(context).size.width,
                        borderRadius: 4.0,
                        marginTop: isHover ? 0 : 16,
                        marginLeft: isHover ? 0 : 16,
                        marginRight: isHover ? 0 : 16,
                        child: RImageNetwork(
                          url: "https://filecdn.dinetest.com/files/6183526/web/data/template_image.png",
                        ),
                      ),
                      Visibility(
                        visible: isHover ? true : false,
                        child: RContainer(
                          bgColor: AppThemes.getBackgroundColor().withOpacity(0.40),
                          borderRadius: 4.0,
                          marginTop: isHover ? 0 : 16,
                          marginLeft: isHover ? 0 : 16,
                          marginRight: isHover ? 0 : 16,
                          alignment: Alignment.center,
                          child: const RSVGIcon(
                            imageName: 'icon_search_plus',
                            imagePath: 'icon',
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: RContainer(
                        marginLeft: 16,
                        marginRight: 16,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 7,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: RText(
                                  text: templateIem['title'],
                                  style: TextStyleTypography.typoNormalStyle16.copyWith(
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: RContainer(
                                    bgColor: AppThemes.getCardColor(),
                                    borderRadius: 4,
                                    child: RText(
                                      paddingTop: 2,
                                      paddingBottom: 2,
                                      paddingLeft: 8,
                                      paddingRight: 8,
                                      text: templateIem['price'] == 'Free' ? templateIem['price'] : '\$ ${templateIem['price']}',
                                      style: AppThemes.frontStyle12().copyWith(
                                        color: Theme.of(context).colorScheme.onPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showDialogView(BuildContext context) {
    return showDialog(
      context: context, // useSafeArea: false,
      builder: (context) {
        return Dialog(
          elevation: 16,
          insetPadding: EdgeInsets.only(
            top: 0,
            bottom: 0,
            left: MediaQuery.of(context).size.width / 8,
            right: MediaQuery.of(context).size.width / 8,
          ),
          child: RContainer(
            borderRadius: 0,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: RColumn(
              children: [
                RContainer(
                  padding: 16.0,
                  borderRadius: 0,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x3F000000),
                        blurRadius: 12,
                        offset: Offset(0, 5),
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: RRow(
                    children: [
                      InkWell(
                        onTap: () {
                          CustomNavigationHelper.router.pop();
                        },
                        child: const RSVGIcon(imageName: 'icon_arrow_left', imagePath: 'icon'),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      RText(
                        text: 'Landing Page (Template Name)',
                        style: TextStyleTypography.heading16.copyWith(
                          color: const Color(0xFF0F1728),
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {},
                        child: RText(
                          text: 'Free',
                          paddingLeft: 10.0,
                          paddingRight: 10.0,
                          paddingTop: 6.0,
                          paddingBottom: 6.0,
                          style: AppThemes.frontStyle14().copyWith(
                            color: ColorConstants.information0,
                          ),
                        ),
                      ),
                      RButton(
                        text: 'Use this template',
                        textStyle: TextStyleTypography.typoMediumStyle12.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                        bgColor: ColorConstants.information0,
                        color: Theme.of(context).colorScheme.onPrimary,
                        innerpaddingLeft: 14.0,
                        innerpaddingRight: 14.0,
                        innerpaddingTop: 6.0,
                        innerpaddingBottom: 6.0,
                        alignment: Alignment.center,
                        onPressed: () {
                          CustomNavigationHelper.router.pop();
                          CustomNavigationHelper.router.push(CustomNavigationHelper.editorViewPath);
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Stack(
                      children: [
                        RImageNetwork(
                          url: "https://filecdn.dinetest.com/files/6183526/web/data/template.png",
                          width: MediaQuery.of(context).size.width,
                          color: Color(0xFFFF0000),
                        ),
                        Container(
                          color: Color(0x33D4D4D4),
                          height: MediaQuery.of(context).size.height,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

///End
