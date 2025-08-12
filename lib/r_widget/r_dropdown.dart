import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/editor_dashboard/common_view/dropdownButton/DropdownButtonFormField.dart' as dropdown;
import 'package:kuick_diagram/home/theme/data.dart';
import 'r_row.dart';
import 'r_svgicon.dart';
import 'r_text.dart';

enum DropDownBroder { Default, UnderLine, Outline }
enum ItemDropDownBorder {Default, UnderLine, Outline, BoxBorder }

class RDropdown<T> extends StatefulWidget {
  T? selectedValue;
  final List<T> items;
  final EdgeInsets? dropdownMargin;
  final String Function(T) itemAsString;
  final ValueChanged<T> onChanged;
  final String hint;
  final double cornerRadius;
  final DropDownBroder borderType;
  final Color? themeColor, bgColor;
  final String? errorText;
  final String? textValue;
  final bool hasBorder;
  final Widget? icon;
  final Widget? expandIcon;
  final EdgeInsetsGeometry padding;
  final Color? defaultTextColor;
  final Color borderColor;
  final Color activeColor;
  final Color? menuItemColor;
  final Color? menuHighlightColor;
  final double height;
  final double width;
  final bool readOnly;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final TextStyle? itemTextStyle;
  final double? iconWidth;
  final double? margin;
  final double? marginLeft;
  final double? marginTop;
  final double? marginRight;
  final double? marginBottom;
  final double? iconWidths;
  final Alignment alignment;
  final EdgeInsets? hintPadding;
  final bool showCheckIcon;
  final bool? isRightContent;
  final String? rightText;
  final double? itemHeight;
  final bool idvalidateDropDown;
  final bool isDashboard;
  final bool isNotification;
  final bool isSelectedEnable;
  final EdgeInsetsGeometry? dropdownPadding;
  final double? dropdownBorderRadius;
  final ItemDropDownBorder  itemBorderType;
  final Color? itemBorderColor;
  final Color? itemHoverColor;
  final double? itemBorderWidth;
  final String? Function(T?)? validator;
  final Offset? offset;

  RDropdown({
    super.key,
    this.dropdownMargin,
    this.padding = QDropDownConstant.padding,
    required this.height,
    required this.width,
    required this.selectedValue,
    required this.items,
    this.alignment = QDropDownConstant.alignment,
    required this.itemAsString,
    this.itemHeight = QDropDownConstant.itemHeight,
    this.hintPadding = QDropDownConstant.padding,
    required this.onChanged,
    this.menuItemColor,
    this.menuHighlightColor,
    this.textValue,
    this.expandIcon,
    this.iconWidth = QDropDownConstant.iconWidth,
    this.hint = QDropDownConstant.hint,
    this.style,
    this.hintStyle,
    this.itemTextStyle,
    this.icon,
    this.isRightContent = QDropDownConstant.isRightContent,
    this.rightText,
    this.cornerRadius = QDropDownConstant.cornerRadius,
    this.borderType = QDropDownConstant.borderType,
    this.themeColor,
    this.bgColor,
    this.defaultTextColor =QDropDownConstant.defaultTextColor, //const Color(0xFFC8C8C8),
    this.hasBorder = QDropDownConstant.hasBorder,
    this.readOnly = QDropDownConstant.readOnly,
    this.borderColor = QDropDownConstant.defaultColor, //Color(0xFFC8C8C8),
    this.activeColor = QDropDownConstant.activeColor, //const Color(0xFF183053),
    this.iconWidths,
    this.margin,
    this.marginLeft,
    this.marginBottom,
    this.marginRight,
    this.marginTop,
    this.showCheckIcon = QDropDownConstant.showCheckIcon,
    this.idvalidateDropDown = false,
    this.errorText,
    this.isDashboard = false,
    this.isNotification = false,
    this.isSelectedEnable = false,
    this.validator,
    this.dropdownPadding,
    this.dropdownBorderRadius,
    this.itemBorderType = ItemDropDownBorder.Default,
    this.itemBorderColor,
    this.itemHoverColor,
    this.itemBorderWidth,
    this.offset
  });

  @override
  State<RDropdown<T>> createState() => _RDropdownState<T>();
}

class _RDropdownState<T> extends State<RDropdown<T>> {
  bool isFocused = false;
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.findAncestorStateOfType<NavigatorState>() != null) {
        setState(() {
          isExpanded = false;
        });
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (hasFocus) {
        setState(() {
          isFocused = hasFocus;
          // isExpanded = !hasFocus;
        });
      },
      child: Container(
        width: widget.width,
        height: widget.height,
        margin: getMargin(),
        decoration: BoxDecoration(
          color: widget.bgColor,
          borderRadius: BorderRadius.circular(widget.cornerRadius), // Uniform radius
        ),
        child: dropdown.DropdownButtonFormField2<T>(
            dropdownPadding: widget.dropdownPadding ?? const EdgeInsets.all(5),
            // dropdownPadding: EdgeInsets.all(50),
            /* dropdownDecoration: BoxDecoration(
              color: widget.menuItemColor ?? Colors.black,
              borderRadius: BorderRadius.circular(widget.dropdownBorderRadius??4),
              border: Border.all(
                color: AppThemes.color2,//Colors.white,//widget.borderColor,
                width: 1,
              ),
            ),*/
            dropdownDecoration: getDropdownDecoration(
              type: widget.itemBorderType,
              itemBackgroundColor: widget.menuItemColor,
              itemBorderColor: widget.itemBorderColor ?? widget.menuItemColor ?? AppThemes.color9,
              itemBorderRadius: widget.dropdownBorderRadius ?? 4,
              itemBorderWidth: widget.itemBorderWidth ?? 1,
            ),
            validator: widget.validator,
            value: widget.isSelectedEnable ? widget.selectedValue : null,
            cavasColor: widget.menuItemColor??Color(0xff262522),
            offset: Offset(0, widget.dropdownMargin?.top ?? 5), /*Offset.fromDirection(100),*/
            //validator: widget.idvalidateDropDown ? (value) => value == null ? widget.errorText ?? 'Please select an item' : null : null,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            showHighlightColor: false,
            focusColor: widget.bgColor,
            itemPadding:EdgeInsets.zero,
            itemHeight: widget.itemHeight!,
            hint: Padding(
              padding: widget.hintPadding!,
              child: Container(
                  alignment: widget.alignment,
                  width: (widget.width - widget.iconWidth!),
                  child: widget.isRightContent!
                      ? RRow(
                    children: [
                      Expanded(
                          flex: 1,
                          child: RText(
                              text: widget.hint,
                              color:widget.hintStyle!=null?null:widget.defaultTextColor??Theme.of(context).colorScheme.onPrimary,
                              style:widget.hintStyle?? widget.style
                          )),
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: RText(
                            text: widget.rightText!,
                            color:widget.hintStyle!=null?null: widget.defaultTextColor??Theme.of(context).colorScheme.onPrimary,
                            style:widget.hintStyle?? widget.style),
                      ),
                    ],
                  )
                      : RText(
                      text: widget.hint,
                      color:widget.hintStyle!=null?null:widget.defaultTextColor??Theme.of(context).colorScheme.onPrimary,
                      style:widget.hintStyle?? widget.style)),
            ),
            isExpanded: true,
            selectedItemBuilder: (context) =>
                widget.items.map<dropdown.DropdownMenuItem<T>>((T value) {
                  return dropdown.DropdownMenuItem<T>(
                      value: value,
                      alignment: widget.alignment,
                      child: Padding(
                        padding: widget.hintPadding!,
                        child: RText(
                            text:  widget.itemAsString(value),
                            color: widget.defaultTextColor??Theme.of(context).colorScheme.onPrimary,
                            style:widget.style),
                      ));
                }).toList(),
            items: widget.items.map<dropdown.DropdownMenuItem<T>>((T value) {
              //bool selectedValue = widget.itemAsString(value) == widget.selectedValue && widget.showCheckIcon;
              bool selectedValue = value == widget.selectedValue;
              return dropdown.DropdownMenuItem<T>(
                value: value,
                alignment: widget.alignment,
                child: ColoredBox(
                  color: widget.menuItemColor ?? Colors.transparent,
                  child: HoverBuilder(
                    builder: (isHover) {
                      return Container(
                        color: isHover ? widget.itemHoverColor : selectedValue ? widget.activeColor : null,
                        padding: const EdgeInsets.only(left: 5, right: 10.0, top: 5, bottom: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            selectedValue && widget.showCheckIcon
                                ? RSVGIcon(
                              imageName: "checkmark",
                              imagePath: "svg",
                              width: 17,
                              height: 17,
                              color: Theme.of(context).colorScheme.onPrimary,
                            )
                                : const SizedBox(),
                            const SizedBox(width: 5),
                            Flexible(
                              child: RText(
                                text: widget.itemAsString(value) != "Remove"
                                    ? widget.itemAsString(value)
                                    : "0px",
                                color: widget.hint == "Filter By"
                                    ? Theme.of(context).colorScheme.onPrimary
                                    : widget.defaultTextColor,
                                style: widget.itemTextStyle ?? Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );

            }).toList(),
            onChanged: (v) => _onChangeValue(v as T),
            //decoration: decoration,
            decoration: InputDecoration(
                contentPadding: widget.padding,
                errorText: "sorry....",
                errorStyle: TextStyle(color: AppThemes.errorColor, fontSize: 12),
                border: OutlineInputBorder(
                  borderSide: widget.hasBorder
                      ? BorderSide(
                    color: isFocused
                        ? widget.activeColor
                        : widget.borderColor,
                  )
                      : BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.cornerRadius),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: widget.hasBorder
                      ? BorderSide(color: widget.borderColor)
                      : BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.cornerRadius),
                ),
                focusedBorder: OutlineInputBorder(
                  //borderSide: BorderSide(color: widget.activeColor),
                  borderSide: widget.hasBorder
                      ? BorderSide(
                    color: isFocused
                        ? widget.activeColor
                        : widget.borderColor,
                  )
                      : BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.cornerRadius),
                ),
                errorBorder:  OutlineInputBorder(
                  borderRadius: BorderRadius.circular(2),
                  borderSide: BorderSide(width: 2, color: AppThemes.errorColor),
                )
            ),
            //icon:  Icon(Icons.arrow_drop_down),
            iconBuilder:(val)=> Container(
                height: widget.isNotification ? 12 : 31,
                width:widget.iconWidths??(widget.isNotification ? 12 : 25),
                decoration: BoxDecoration(
                  color: widget.isDashboard
                      ? Colors.transparent
                      : Theme.of(context).dividerColor,
                ),
                child: val ? widget.expandIcon : widget.icon),
            onTap: () {
              setState(() {
                // isExpanded = !isExpanded;
                isExpanded = true;
              });
            },
            style: getFontStyle(
                fontfamily: TextStyleTypography.fontFamily,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w500,
                fontSize: 12,
                color: widget.defaultTextColor??Theme.of(context).colorScheme.onPrimary,
                activeColor: widget.activeColor,
                isFocused: isFocused)),
      ),
    );
  }

  _onChangeValue(T temp) {
    /* widget.selectedValue = temp;
    widget.onChanged(widget.selectedValue as T); */
    setState(() {
      widget.selectedValue = temp;
      isExpanded = false; // Reset when an item is selected
      widget.onChanged(widget.selectedValue as T);
    });
  }

  TextStyle getFontStyle(
      {String? fontfamily,
        FontStyle? fontStyle,
        FontWeight? fontWeight,
        double? fontSize,
        Color? color,
        Color? activeColor,
        bool? isFocused}) {
    TextStyle style = TextStyle(
      fontFamily: fontfamily,
      fontStyle: fontStyle,
      fontWeight: fontWeight,
      fontSize: fontSize,
      color: isFocused == true ? activeColor : color,
    );
    if (widget.style != null) {
      style = widget.style!.copyWith(
        color: isFocused == true ? activeColor : color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        fontFamily: TextStyleTypography.fontFamily,
      );
    }
    return style;
  }

  EdgeInsets getMargin() {
    var margin = const EdgeInsets.all(0);
    if (widget.margin != null) {
      margin = EdgeInsets.all(widget.margin!);
    }
    if (widget.marginLeft != null ||
        widget.marginRight != null ||
        widget.marginTop != null ||
        widget.marginBottom != null) {
      margin = EdgeInsets.only(
          left: widget.marginLeft ?? 0,
          right: widget.marginRight ?? 0,
          top: widget.marginTop ?? 0,
          bottom: widget.marginBottom ?? 0);
    }
    return margin;
  }
}
BoxDecoration? getDropdownDecoration({
  required ItemDropDownBorder type,
  required Color? itemBackgroundColor,
  required Color itemBorderColor,
  required double itemBorderRadius,
  required double itemBorderWidth,
}) {
  if (type == ItemDropDownBorder.Outline) {
    return BoxDecoration(
      color: itemBackgroundColor ?? Colors.black/*AppThemes.fixColor4*/,
      borderRadius: BorderRadius.circular(itemBorderRadius),
      border: Border(
        bottom: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        top: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        right: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        left: BorderSide(color: itemBorderColor, width: itemBorderWidth),
      ),
    );
  } else if (type == ItemDropDownBorder.UnderLine) {
    return BoxDecoration(
      color: itemBackgroundColor ??Colors.black /*AppThemes.fixColor4*/,
      borderRadius: BorderRadius.circular(itemBorderRadius),
      border: Border(
        bottom: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        top: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        right: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        left: BorderSide(color: itemBorderColor, width: itemBorderWidth),
      ),
    );
  } else if (type == ItemDropDownBorder.BoxBorder) {
    return BoxDecoration(
      color: itemBackgroundColor ?? Colors.black/*AppThemes.fixColor4*/,
      borderRadius: BorderRadius.circular(itemBorderRadius),
      border: Border(
        bottom: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        top: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        right: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        left: BorderSide(color: itemBorderColor, width: itemBorderWidth),
      ),
    );
  }
  else {
    return BoxDecoration(
      color: itemBackgroundColor ?? Colors.black/*AppThemes.fixColor4*/,
      borderRadius: BorderRadius.circular(itemBorderRadius),
      border: Border(
        bottom: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        top: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        right: BorderSide(color: itemBorderColor, width: itemBorderWidth),
        left: BorderSide(color: itemBorderColor, width: itemBorderWidth),
      ),
    );
  }
}


