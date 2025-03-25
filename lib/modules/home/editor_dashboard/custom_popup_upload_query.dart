import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class CustomPopupUploadQuery extends StatefulWidget {
  final void Function(String?)? onTap;

  CustomPopupUploadQuery({this.onTap});

  @override
  State<CustomPopupUploadQuery> createState() => _SelectPopupWidgetState();
}

class _SelectPopupWidgetState extends State<CustomPopupUploadQuery> {
  static final _formCustomPopupUploadQueryKey = GlobalKey<FormState>();
  final _createFieldKey = GlobalKey<FormFieldState>();
  bool isErrorShow = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: contentBox(context),
    );
  }

  Widget contentBox(BuildContext context) {
    return RContainer(
        height: 360,
        width: 430,
        bgColor: ColorConstants.black11,
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(31.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RText(text: 'Upload Query', style: TextStyleTypography.typoMediumStyle24.copyWith(fontWeight: FontWeight.w600), color: ColorConstants.white),
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context, true);
                        },
                        child: RContainer(
                          decoration: BoxDecoration(
                            color: ColorConstants.black7,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: ColorConstants.black7, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          padding: 3,
                          child: const RSVGIcon(
                            imageName: "remove",
                            imagePath: "svg",
                            height: 24.0,
                            width: 24.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 32,
                ),
                Form(
                  key: _formCustomPopupUploadQueryKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RText(text: 'Type or paste the query map here', style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w700), color: ColorConstants.white),
                      const SizedBox(
                        height: 6,
                      ),
                      SizedBox(
                        height: 105,
                        child: TextFormField(
                          textAlignVertical: TextAlignVertical.top,
                          maxLines: null, // Allows the text to expand vertically
                          expands: true,
                          cursorColor: ColorConstants.black4,
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            color: ColorConstants.white,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Enter text',
                            hintStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              color: ColorConstants.black9,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4), // Rounded corners
                              borderSide: BorderSide(
                                color: QInputTextConstant.defaultDisableColor, // Border color
                                width: 1, // Border width
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4), // Same radius for enabled state
                              borderSide: BorderSide(
                                color: QInputTextConstant.defaultDisableColor, // Same color when enabled
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4), // Same radius for focused state
                              borderSide: BorderSide(
                                color: QInputTextConstant.defaultDisableColor, // Same color when focused
                                width: 1,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12), // Reduced vertical padding
                          ),
                        ),
                      )


                    ],
                  ),
                ),

                const SizedBox(
                  height: 18,
                ),
                GestureDetector(
                  onTap: () {},
                  child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF1874DA),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: RText(
                        text: 'Submit',
                        bgColor: ColorConstants.information0,
                        color: ColorConstants.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
