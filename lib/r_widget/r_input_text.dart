import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';




import 'r_container.dart';
import 'r_svgicon.dart';
import 'r_text.dart';

enum InputType {
  Text,
  Email,
  Number,
  Password,
  PaymentCard,
  CardExpiry,
  Amount,
  Textarea,
  Tel,
  BulkNumber,
  BulkEmail,
  Pin,
  Percentage,
  url
}

//border Type
enum BorderType { Default, UnderLine, none }

//Credit card number formatter
class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue previousValue,
      TextEditingValue nextValue,
      ) {
    var inputText = nextValue.text;

    if (nextValue.selection.baseOffset == 0) {
      return nextValue;
    }

    var bufferString = StringBuffer();
    for (int i = 0; i < inputText.length; i++) {
      bufferString.write(inputText[i]);
      var nonZeroIndexValue = i + 1;
      if (nonZeroIndexValue % 4 == 0 && nonZeroIndexValue != inputText.length) {
        bufferString.write(' ');
      }
    }

    var string = bufferString.toString();
    return nextValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(
        offset: string.length,
      ),
    );
  }
}

//Credit card expiry date formatter
class CardMonthInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var newText = newValue.text;

    if (newValue.selection.baseOffset == 0) {
      return newValue;
    }

    var buffer = StringBuffer();
    for (int i = 0; i < newText.length; i++) {
      buffer.write(newText[i]);
      var nonZeroIndex = i + 1;
      if (nonZeroIndex % 2 == 0 && nonZeroIndex != newText.length) {
        buffer.write('/');
      }
    }

    var string = buffer.toString();
    return newValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}

class RInputText extends StatefulWidget {
  final TextEditingController? controller;
  final bool isDense;
  final bool autofocus;
  final String? hintTextString;
  final TextStyle? hintStyle;
  final String? helperTextString;
  final TextStyle? helperStyle;
  final String? labelText;
  final int? minLength;
  final String passwordValidationType;
  final String numberValidationType;
  final bool recheck;
  final String? customErrorMessage;
  final InputType inputType;
  final BorderType borderType;
  final Color? themeColor;
  final double? cornerRadius;
  final int? maxLength;
  final Widget? prefixIcon;
  final BoxConstraints? prefixBoxContraints;
  final BoxConstraints? suffixBoxContraints;
  final Color? textColor;
  final String? errorMessage;
  final bool isValidationRequired;
  final bool isOptionalButNeedToValidate;
  final Function()? onTab;
  final Function()? onEditingComplete;
  final Function(String)? onChange;
  final Function(String)? onSubmit;
  final Function()? onColorPicked;
  final bool readOnly;
  final bool isTextCenter;
  final String counterTextValue;
  final FocusNode? focusNode;
  final double? fontSize;
  final Widget? prefix;
  final Widget? suffix;
  final EdgeInsetsGeometry? contentPadding;
  final bool enabled;
  final Color? fillColor;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final String? suffixImageName;
  final double? suffixImageSize;
  final double? suffixImagePadding;
  final bool? needFixedHeight;
  final int? maxLines;
  final String? obscuringCharacter;
  final String? initialValue;
  final bool? showCounterText;
  final TextInputAction? textInputAction;
  final bool? defaultValidator;
  final bool visibleClearIcon;
  final double? labelTextSize;
  final Color hintTextColor;
  final Color color;
  final Color? bgColor;
  final Color disableColor;
  final Color focusColor;
  final Color borderColor;
  final Color cursorColor;
  final Color errorColor;
  final double borderWidth;
  final double horizontalGap;
  final double? height;
  final double? width;
  final double verticalGap;
  final double outlineBorderRadius;
  final FontWeight fontWeight;
  final FontWeight errorFontWeight;
  final double? errorFontSize;
  final double? padding;
  final double? paddingLeft;
  final double? paddingTop;
  final double? paddingRight;
  final double? paddingBottom;
  final double? margin;
  final double? marginLeft;
  final double? marginTop;
  final double? marginRight;
  final double? marginBottom;
  final int? customize;
  final bool? visibilityOnOffSwitch;
  final bool? isEndTextShow;
  final bool? isEndContainerShow;
  final bool? isDropDownShow;
  final String? endText;
  final double? endTextSize;
  final bool? visibility;
  final Color? inputBoxContainerColor;
  final double? iconContainerWidth;
  final double? iconContainerHeight;
  final TextCapitalization textCapitalization;

  // bool isAngle;
  final Color? containerBgColor;
  final String? dropUpIconName;
  final String? dropUpIconPath;
  final String? dropDownIconName;
  final String? dropDownIconPath;

  // final double? dropIconWidth;
  // final double? dropIconHeight;
  final bool isSetting;
  final bool? inputTextPrefixShow;
  final String? inputTextPrefixText;
  final bool? inputTextSuffixShow;
  final String? inputTextSuffixText;
  final double? endTextPadding;
  final bool? isColorWidgetShow;
  final bool? isOnlyTextFieldShow;
  final double? suffixIconSize;
  final Color? suffixIconColor;
  final void Function(int?)? onValued;
  final bool? textFieldDecorationFilled;
  final bool? isUpArrowPress;
  final bool? isDownArrowPress;
  final int? value;
  const RInputText({
    super.key,
    this.isSetting = false,
    this.value,
    this.isUpArrowPress = false,
    this.isDownArrowPress = false,
    this.visibilityOnOffSwitch,
    this.visibility,
    this.controller,
    this.customize,
    this.autofocus = QInputTextConstant.autofocus,
    this.isDense=QInputTextConstant.isDense,
    this.bgColor,
    this.hintTextString,
    this.hintStyle,
    this.helperTextString,
    this.height,
    this.width,
    this.helperStyle,
    this.labelText,
    this.minLength,
    this.passwordValidationType = QInputTextConstant.passwordValidationType,
    this.numberValidationType = QInputTextConstant.numberValidationType,
    this.recheck = QInputTextConstant.recheck,
    this.customErrorMessage,
    this.inputType = QInputTextConstant.inputType,
    this.borderType = QInputTextConstant.borderType,
    this.themeColor,
    this.fillColor,
    this.cornerRadius,
    this.maxLength,
    this.prefixIcon,
    this.prefixBoxContraints,
    this.suffixBoxContraints,
    this.textColor,
    this.errorMessage,
    this.iconContainerWidth,
    this.iconContainerHeight,
    this.isValidationRequired = QInputTextConstant.isValidationRequired,
    this.isOptionalButNeedToValidate =
        QInputTextConstant.isOptionalButNeedToValidate,
    this.onTab,
    this.onEditingComplete,
    this.onChange,
    this.onSubmit,
    this.onColorPicked,
    this.readOnly = QInputTextConstant.readOnly,
    this.isTextCenter = QInputTextConstant.isTextCenter,
    this.counterTextValue = QInputTextConstant.counterTextValue,
    this.focusNode,
    this.fontSize = QInputTextConstant.fontSize,
    this.prefix,
    this.suffix,
    this.contentPadding,
    this.enabled = QInputTextConstant.enabled,
    this.validator,
    this.suffixIcon,
    this.suffixImageName,
    this.suffixImageSize,
    this.suffixImagePadding,
    this.needFixedHeight,
    this.maxLines,
    this.obscuringCharacter,
    this.initialValue,
    this.showCounterText,
    this.textInputAction,
    this.defaultValidator = QInputTextConstant.defaultValidator,
    this.labelTextSize = QInputTextConstant.labelTextSize,
    this.endTextSize = QInputTextConstant.endTextSize,
    this.visibleClearIcon = QInputTextConstant.visibleClearIcon,
    this.containerBgColor,
    this.hintTextColor = QInputTextConstant.hintTextColor,
    this.color = QInputTextConstant.defaultTextColor,
    this.disableColor = QInputTextConstant.defaultDisableColor,
    this.focusColor = QInputTextConstant.defaultFocusColor,
    this.borderColor = QInputTextConstant.defaultBorderColor,
    this.cursorColor = QInputTextConstant.defaultCursorColor,
    this.errorColor = QInputTextConstant.defaultErrorColor,
    this.borderWidth = QInputTextConstant.borderWidth,
    this.horizontalGap = QInputTextConstant.horizontalGap,
    this.verticalGap = QInputTextConstant.verticalGap,
    this.outlineBorderRadius = QInputTextConstant.outlineBorderRadius,
    this.fontWeight = QInputTextConstant.defaultFontWeight,
    this.errorFontWeight = QInputTextConstant.errorFontWeight,
    this.errorFontSize = QInputTextConstant.errorFontSize,
    this.paddingLeft,
    this.paddingTop,
    this.paddingRight,
    this.paddingBottom,
    this.margin,
    this.marginLeft,
    this.marginTop,
    this.marginRight,
    this.marginBottom,
    this.padding,
    this.isEndTextShow = QInputTextConstant.isEndTextShow,
    this.isEndContainerShow = QInputTextConstant.isEndContainerShow,
    this.isDropDownShow = QInputTextConstant.isDropDownShow,
    this.endText,
    this.onValued,
    this.dropUpIconName,
    this.dropUpIconPath,
    this.dropDownIconName,
    this.dropDownIconPath,
    this.inputTextPrefixShow = QInputTextConstant.inputTextPrefixShow,
    this.inputTextPrefixText = QInputTextConstant.inputTextPrefixText,
    this.inputTextSuffixShow = QInputTextConstant.inputTextSuffixShow,
    this.inputTextSuffixText = QInputTextConstant.inputTextSuffixText,
    this.endTextPadding = QInputTextConstant.endTextPadding,
    this.isColorWidgetShow = QInputTextConstant.isColorWidgetShow,
    this.suffixIconSize = QInputTextConstant.suffixIconSize,
    this.isOnlyTextFieldShow = false,
    this.inputBoxContainerColor,
    this.textCapitalization = TextCapitalization.words,
    this.textFieldDecorationFilled = false,
    this.suffixIconColor,
  });

  @override
  State<RInputText> createState() => _RInputTextState();
}

class _RInputTextState extends State<RInputText> {
  bool _isValidate = false;
  bool _isVisibility = false;
  bool? _visibilityOnOffSwitch;
  String validationMessage = '';
  late TextEditingController textEditController;

  @override
  void initState() {
    super.initState();
    //getInitialValSet();
    _isVisibility = widget.visibilityOnOffSwitch ?? false;
  }

  getInitialValSet() {
    // If the controller is not provided, create a new one
    textEditController = widget.controller ?? TextEditingController();
    //_isVisibility =  widget.visibility??getVisibility();
    _visibilityOnOffSwitch =
        widget.visibilityOnOffSwitch ?? getVisibilityOnOffSwitch();
  }

  @override
  Widget build(BuildContext context) {
    getInitialValSet();
    return RContainer(
      height: widget.height,
      width: widget.width != null ? widget.width! + 5 : widget.width,
      color: widget.bgColor,
      marginBottom: widget.marginBottom,
      marginTop: widget.marginTop,
      marginLeft: widget.marginLeft,
      marginRight: widget.marginRight,
      paddingBottom: widget.paddingBottom,
      paddingTop: widget.paddingTop,
      paddingLeft: widget.paddingLeft,
      paddingRight: widget.paddingRight,
      borderRadius: widget.cornerRadius,
      bgColor: widget.bgColor,
      child: widget.isEndContainerShow!
          ? Directionality(
        textDirection: TextDirection.ltr,
        child: Padding(
          padding: widget.isEndTextShow!
              ? EdgeInsets.only(right: widget.endTextPadding!)
              : widget.isColorWidgetShow!
              ? EdgeInsets.only(right: widget.endTextPadding!)
              : EdgeInsets.zero,
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: TextFormField(
                  textDirection: TextDirection.ltr,
                  textAlignVertical: TextAlignVertical.center,
                  controller: textEditController,
                  obscuringCharacter: widget.obscuringCharacter ?? '*',
                  cursorColor: widget.cursorColor,
                  autofocus: widget.autofocus,
                  onChanged: widget.onChange,
                  enabled: widget.enabled,
                  initialValue: widget.initialValue,
                  textCapitalization: widget.textCapitalization,
                  validator: getValidator(),
                  onTap: () {
                    if (widget.readOnly) {
                      widget.onTab?.call();
                    } else {
                      if (!kIsWeb) {
                        if ((Platform.isAndroid || Platform.isIOS)) {
                        } else {
                          // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                          // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                          // ref.watch(isKeyboardCheck.state).state = true;
                        }
                      } else {
                        // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                        // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                        // ref.watch(isKeyboardCheck.state).state = true;
                      }
                      widget.onTab?.call();
                    }
                  },
                  onEditingComplete: widget.onEditingComplete,
                  textAlign: widget.isTextCenter
                      ? TextAlign.center
                      : TextAlign.left,
                  focusNode: widget.focusNode,
                  decoration: textFieldDecoration(context),
                  keyboardType: (!kIsWeb &&
                      !Platform.isWindows &&
                      !Platform.isLinux)
                      ? getKeyboardType()
                      : TextInputType.multiline,
                  obscureText: _isVisibility,
                  maxLines: getMultiLine()
                      ? (widget.maxLines != null && widget.maxLines! > 3)
                      ? widget.maxLines
                      : null
                      : widget.maxLines ?? 1,
                  minLines: getMultiLine() ? 3 : 1,
                  maxLength: widget.maxLength ?? getMaxLength(),
                  style: getTextStyle(),
                  readOnly: widget.readOnly,
                  inputFormatters: getFormatter(),
                  textInputAction:
                  widget.textInputAction ?? TextInputAction.next,
                  scrollPadding: const EdgeInsets.all(0),
                ),
              ),
              if (widget.isDropDownShow!) ...[
                Container(
                  width: widget.iconContainerWidth,
                  height: widget.iconContainerHeight,
                  decoration: BoxDecoration(
                      color: widget.containerBgColor ??
                          Theme.of(context).dividerColor,
                      borderRadius: BorderRadius.only(
                          topRight:
                          Radius.circular(widget.cornerRadius ?? 0),
                          bottomRight:
                          Radius.circular(widget.cornerRadius ?? 0))),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Expanded(
                        child: InkWell(
                          child: RSVGIcon(
                            imageName: widget.dropUpIconName,
                            imagePath: widget.dropUpIconPath,
                            color:
                            Theme.of(context).colorScheme.onPrimary,
                            // width: widget.dropIconWidth,
                            // height: widget.dropIconHeight,
                          ),
                          onTap: () {
                            int currentValue = widget.controller!.text ==
                                ""
                                ? 0
                                : int.parse(widget.controller!.text
                                .replaceAll(
                                widget.inputTextSuffixShow!
                                    ? widget.inputTextSuffixText!
                                    : widget.inputTextPrefixText!,
                                ''));
                            setState(() {
                              if (widget.isUpArrowPress!) {
                                Future.delayed(
                                    const Duration(microseconds: 30), () {
                                  currentValue++;
                                  widget.controller!.text =
                                  '${currentValue > 0 ? currentValue : 1}'
                                      '${widget.inputTextSuffixShow! ? widget.inputTextSuffixText : widget.inputTextPrefixShow! ? widget.inputTextPrefixText : ''}'; // decrementing value
                                  widget.onValued!(currentValue);
                                });
                              } else {
                                currentValue++;
                                widget.controller!.text =
                                '${currentValue > 0 ? currentValue : 0}'
                                    '${widget.inputTextSuffixShow! ? widget.inputTextSuffixText : widget.inputTextPrefixShow! ? widget.inputTextPrefixText : ''}'; // decrementing value
                                widget.onValued!(currentValue);
                              }
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                            child: RSVGIcon(
                              imageName: widget.dropDownIconName,
                              imagePath: widget.dropDownIconPath,
                              color:
                              Theme.of(context).colorScheme.onPrimary,
                              // width: widget.dropIconWidth,
                              // height: widget.dropIconHeight,
                            ),
                            onTap: () {
                              if (widget.isUpArrowPress!) {
                                Future.delayed(
                                    const Duration(microseconds: 30), () {
                                  int currentValue = widget
                                      .controller!.text ==
                                      ""
                                      ? 0
                                      : int.parse(widget.controller!.text
                                      .replaceAll(
                                      widget.inputTextSuffixShow!
                                          ? widget
                                          .inputTextSuffixText!
                                          : widget
                                          .inputTextPrefixText!,
                                      ''));
                                  setState(() {
                                    if (currentValue > 0) {
                                      currentValue--;
                                      widget.controller!.text =
                                      '${currentValue > 0 ? currentValue : 1}'
                                          '${widget.inputTextSuffixShow! ? widget.inputTextSuffixText : widget.inputTextPrefixShow! ? widget.inputTextPrefixText : ''}'; // decrementing value
                                      widget.onValued!(currentValue);
                                    }
                                  });
                                });
                              } else {
                                int currentValue = widget
                                    .controller!.text ==
                                    ""
                                    ? 0
                                    : int.parse(widget.controller!.text
                                    .replaceAll(
                                    widget.inputTextSuffixShow!
                                        ? widget
                                        .inputTextSuffixText!
                                        : widget
                                        .inputTextPrefixText!,
                                    ''));
                                setState(() {
                                  if (currentValue > 0) {
                                    currentValue--;
                                    widget.controller!.text =
                                    '${currentValue > 0 ? currentValue : 0}'
                                        '${widget.inputTextSuffixShow! ? widget.inputTextSuffixText : widget.inputTextPrefixShow! ? widget.inputTextPrefixText : ''}'; // decrementing value
                                    widget.onValued!(currentValue);
                                  }
                                });
                              }
                            }),
                      ),
                    ],
                  ),
                ),
              ],
              if (widget.isColorWidgetShow!) ...[
                GestureDetector(
                  onTap: widget.onColorPicked,
                  child: RContainer(
                    decoration: BoxDecoration(
                      border: Border.all(width: 0.5, color: Colors.grey),
                      color: widget.inputBoxContainerColor??Theme.of(context).dividerColor,
                    ),
                    width: 17,
                    height: 17,
                  ),
                ),
                const SizedBox(width: 5)
              ],
              if (widget.isEndTextShow!) ...[
                const SizedBox(width: 3),
                RText(
                  text: widget.endText ?? '',
                  fontSize: widget.endTextSize ?? 12,
                  fontWeight: widget.fontWeight,
                  style: getTextStyle(),
                ),
              ]
            ],
          ),
        ),
      )
          : widget.isOnlyTextFieldShow!
          ? Directionality(
        textDirection: TextDirection.ltr,
        child: TextFormField(
          textDirection: TextDirection.ltr,
          textAlignVertical: TextAlignVertical.center,
          controller: textEditController,
          obscuringCharacter: widget.obscuringCharacter ?? '*',
          cursorColor: widget.cursorColor,
          autofocus: widget.autofocus,
          onChanged: widget.onChange,
          enabled: widget.enabled,
          initialValue: widget.initialValue,
          onSaved: (String? value) {
            widget.onSubmit?.call(value ?? "");
          },
          validator: getValidator(),
          onTap: () {
            if (widget.readOnly) {
              widget.onTab?.call();
            } else {
              if (!kIsWeb) {
                if ((Platform.isAndroid || Platform.isIOS)) {
                } else {
                  // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                  // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                  // ref.watch(isKeyboardCheck.state).state = true;
                }
              } else {
                // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                // ref.watch(isKeyboardCheck.state).state = true;
              }
              widget.onTab?.call();
            }
          },
          onEditingComplete: widget.onEditingComplete,
          textAlign:
          widget.isTextCenter ? TextAlign.center : TextAlign.left,
          focusNode: widget.focusNode,
          decoration: textFieldDecoration(context),
          keyboardType:
          (!kIsWeb && !Platform.isWindows && !Platform.isLinux)
              ? getKeyboardType()
              : TextInputType.multiline,
          obscureText: _isVisibility ?? false,
          maxLines: getMultiLine()
              ? (widget.maxLines != null && widget.maxLines! > 3)
              ? widget.maxLines
              : null
              : widget.maxLines ?? 1,
          minLines: getMultiLine() ? 3 : 1,
          maxLength: widget.maxLength ?? getMaxLength(),
          style: getTextStyle(),
          readOnly: widget.readOnly,
          inputFormatters: getFormatter(),
          textInputAction:
          widget.textInputAction ?? TextInputAction.next,
          scrollPadding: const EdgeInsets.all(0),
        ),
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if ((!checkEmpty(widget.labelText) &&
              widget.labelText != "select")) ...[
            RText(
              text: widget.labelText ?? '',
              fontSize: widget.labelTextSize ?? 14,
              fontWeight: widget.fontWeight,
              style: getTextStyle(),
            ),
            const SizedBox(height: 6),
          ],
          Directionality(
            textDirection: TextDirection.ltr,
            child: widget.customize == 1
                ? Expanded(
              flex: 1,
              child: TextFormField(
                textDirection: TextDirection.ltr,
                textAlignVertical: TextAlignVertical.center,
                controller: textEditController,
                obscuringCharacter:
                widget.obscuringCharacter ?? '*',
                cursorColor: widget.cursorColor,
                autofocus: widget.autofocus,
                onChanged: widget.onChange,
                enabled: widget.enabled,
                initialValue: widget.initialValue,
                validator: getValidator(),
                onTap: () {
                  if (widget.readOnly) {
                    widget.onTab?.call();
                  } else {
                    if (!kIsWeb) {
                      if ((Platform.isAndroid ||
                          Platform.isIOS)) {
                      } else {
                        // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                        // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                        // ref.watch(isKeyboardCheck.state).state = true;
                      }
                    } else {
                      // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                      // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                      // ref.watch(isKeyboardCheck.state).state = true;
                    }
                    widget.onTab?.call();
                  }
                },
                onEditingComplete: widget.onEditingComplete,
                textAlign: widget.isTextCenter
                    ? TextAlign.center
                    : TextAlign.left,
                focusNode: widget.focusNode,
                decoration: textFieldDecoration(context),
                keyboardType: (!kIsWeb &&
                    !Platform.isWindows &&
                    !Platform.isLinux)
                    ? getKeyboardType()
                    : TextInputType.multiline,
                obscureText: _isVisibility ?? false,
                maxLines: getMultiLine()
                    ? (widget.maxLines != null &&
                    widget.maxLines! > 3)
                    ? widget.maxLines
                    : null
                    : widget.maxLines ?? 1,
                minLines: getMultiLine() ? 3 : 1,
                maxLength: widget.maxLength ?? getMaxLength(),
                style: getTextStyle(),
                readOnly: widget.readOnly,
                inputFormatters: getFormatter(),
                textInputAction: widget.textInputAction ??
                    TextInputAction.next,
                scrollPadding: const EdgeInsets.all(0),
              ),
            )
                : TextFormField(
              textDirection: TextDirection.ltr,
              textAlignVertical: TextAlignVertical.center,
              controller: textEditController,
              obscuringCharacter:
              widget.obscuringCharacter ?? '*',
              cursorColor: widget.cursorColor,
              autofocus: widget.autofocus,
              onChanged: widget.onChange,
              enabled: widget.enabled,
              initialValue: widget.initialValue,
              validator: getValidator(),
              onTap: () {
                if (widget.readOnly) {
                  widget.onTab?.call();
                } else {
                  if (!kIsWeb) {
                    if ((Platform.isAndroid ||
                        Platform.isIOS)) {
                    } else {
                      // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                      // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                      // ref.watch(isKeyboardCheck.state).state = true;
                    }
                  } else {
                    // ref.read(keyboardFormatType.state).state = widget.inputType == InputType.Default || widget.inputType == InputType.Email || widget.inputType == InputType.MultilineText ? "" : "digit";
                    // ref.read(keyboardTextEditingStateProvider.state).state = widget.textEditController;
                    // ref.watch(isKeyboardCheck.state).state = true;
                  }
                  widget.onTab?.call();
                }
              },
              onEditingComplete: widget.onEditingComplete,
              textAlign: widget.isTextCenter
                  ? TextAlign.center
                  : TextAlign.left,
              focusNode: widget.focusNode,
              decoration: textFieldDecoration(context),
              keyboardType: (!kIsWeb &&
                  !Platform.isWindows &&
                  !Platform.isLinux)
                  ? getKeyboardType()
                  : TextInputType.multiline,
              obscureText: _isVisibility ?? false,
              maxLines: getMultiLine()
                  ? (widget.maxLines != null &&
                  widget.maxLines! > 3)
                  ? widget.maxLines
                  : null
                  : widget.maxLines ?? 1,
              minLines: getMultiLine() ? 3 : 1,
              maxLength: widget.maxLength ?? getMaxLength(),
              style: getTextStyle(),
              readOnly: widget.readOnly,
              inputFormatters: getFormatter(),
              textInputAction: widget.textInputAction ??
                  TextInputAction.next,
              scrollPadding: const EdgeInsets.all(0),
            ),
          ),
        ],
      ),
    );
  }

  bool getVisibility() {
    bool isVisibility = false;
    if (widget.inputType == InputType.Textarea) {
      isVisibility = false;
    } else if (widget.inputType == InputType.Textarea) {
      isVisibility = false;
    } else if (widget.inputType == InputType.Password) {
      isVisibility = false;
    }
    return isVisibility;
  }

  bool getVisibilityOnOffSwitch() {
    bool visibilityOnOffSwitch = false;
    if (widget.inputType == InputType.Textarea) {
      visibilityOnOffSwitch = false;
    } else if (widget.inputType == InputType.Password &&
        _visibilityOnOffSwitch == null) {
      visibilityOnOffSwitch = true;
    }
    return visibilityOnOffSwitch;
  }

  bool getMultiLine() {
    bool multiLine = false;
    if (widget.inputType == InputType.Textarea) {
      multiLine = true;
    }
    return multiLine;
  }

  InputDecoration textFieldDecoration(BuildContext context) {
    return InputDecoration(
      contentPadding: widget.contentPadding ??
          EdgeInsets.symmetric(
            vertical: widget.verticalGap,
            horizontal: widget.horizontalGap,
          ),
      counterText: widget.showCounterText == true
          ? null
          : widget.inputType == InputType.Textarea && widget.maxLength != 0
          ? null
          : "",
      enabledBorder: getBorder(),
      disabledBorder: disabledBorder(),
      focusedBorder: getFocusBorder(),
      errorBorder: getErrorBorder(),
      focusedErrorBorder: getErrorBorder(),
      filled: widget.textFieldDecorationFilled! ? true : !widget.enabled,
      fillColor: widget.enabled
          ? widget.fillColor ?? Colors.transparent
          : QInputTextConstant.disableFillColor,
      //Colors.transparent,
      suffix: widget.suffix,
      prefix: widget.prefix,
      prefixIcon: widget.prefixIcon,
      prefixIconConstraints: widget.prefixBoxContraints,
      suffixIconConstraints: widget.suffixBoxContraints,
      suffixIcon:
      _visibilityOnOffSwitch ?? false ? getSuffixIcon() : widget.suffixIcon,
      hintText: widget.hintTextString,
      hintStyle: widget.hintStyle ?? getHintTextStyle(),
      helperText: widget.helperTextString,
      helperStyle: widget.helperStyle,
      errorStyle: getErrorTextStyle(),
      alignLabelWithHint: true,
      isDense: widget.isDense
    );
  }

  //get border of text input filed
  getBorder() {
    if (widget.borderType == BorderType.Default) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide: BorderSide(width: widget.borderWidth, color: widget.isSetting ? widget.borderColor : Theme.of(context).dividerColor),
      );
    } else if (widget.borderType == BorderType.UnderLine) {
      return UnderlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide: BorderSide(
            width: widget.borderWidth, color: Theme.of(context).dividerColor),
      );
    } else {
      return InputBorder.none;
    }
  }

  disabledBorder() {
    if (widget.borderType == BorderType.Default) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide: BorderSide(
            width: widget.borderWidth,
            color: widget.isSetting
                ? widget.borderColor
                : Theme.of(context).dividerColor),
      );
    } else if (widget.borderType == BorderType.UnderLine) {
      return UnderlineInputBorder(
          borderRadius: BorderRadius.circular(
              widget.cornerRadius ?? widget.outlineBorderRadius),
          borderSide: BorderSide(
              width: widget.borderWidth,
              color: Theme.of(context).dividerColor));
    } else {
      return InputBorder.none;
    }
  }

  // get Focus of textinput filed
  getFocusBorder() {
    if (widget.borderType == BorderType.Default) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide: BorderSide(
            width: widget.borderWidth,
            color: widget.isSetting
                ? widget.borderColor
                : Theme.of(context).dividerColor),
      );
    } else if (widget.borderType == BorderType.UnderLine) {
      return UnderlineInputBorder(
          borderRadius: BorderRadius.circular(
              widget.cornerRadius ?? widget.outlineBorderRadius),
          borderSide: BorderSide(
              width: widget.borderWidth,
              color: Theme.of(context).dividerColor));
    } else {
      return InputBorder.none;
    }
  }

  //get error border of text input field
  getErrorBorder() {
    if (widget.borderType == BorderType.Default) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide:
        BorderSide(width: widget.borderWidth, color: widget.errorColor),
      );
    } else if (widget.borderType == BorderType.UnderLine) {
      return UnderlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide:
        BorderSide(width: widget.borderWidth, color: widget.errorColor),
      );
    } else {
      return InputBorder.none;
    }
  }

  //get focus error border of text input field
  getFocusErrorBorder() {
    if (widget.borderType == BorderType.Default) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide: BorderSide(
            width: widget.borderWidth, color: Theme.of(context).dividerColor),
      );
    } else if (widget.borderType == BorderType.UnderLine) {
      return UnderlineInputBorder(
        borderRadius: BorderRadius.circular(
            widget.cornerRadius ?? widget.outlineBorderRadius),
        borderSide: BorderSide(
            width: widget.borderWidth, color: Theme.of(context).dividerColor),
      );
    } else {
      return InputBorder.none;
    }
  }

  // formatter on basis of text input type
  List<TextInputFormatter> getFormatter() {
    if (widget.inputType == InputType.PaymentCard) {
      List<TextInputFormatter> paymentFormatter = [
        FilteringTextInputFormatter.digitsOnly,
        CardNumberFormatter(),
      ];
      return paymentFormatter;
    } else if (widget.inputType == InputType.CardExpiry) {
      List<TextInputFormatter> expiryFormatter = [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(4),
        CardMonthInputFormatter()
      ];
      return expiryFormatter;
    } else if (widget.inputType == InputType.Number) {
      return [FilteringTextInputFormatter.digitsOnly];
    } else if (widget.inputType == InputType.Amount) {
      return [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))];
    } else if (widget.inputType == InputType.Percentage) {
      return [
        FilteringTextInputFormatter.allow(
            RegExp(r'^((?!0)\d{1,10}|0|\.\d{1,2})($|\.$|\.\d{1,2}$)'))
      ];
    } else if (widget.inputType == InputType.Tel) {
      return [FilteringTextInputFormatter.digitsOnly];
    } else if (widget.inputType == InputType.Text) {
      //return [FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9@%,]+|\s"))];
      return [
        TextInputFormatter.withFunction((oldValue, newValue) => newValue)
      ];
      // else if (widget.inputType == InputType.MultilineText){
      //    return [LengthLimitingTextInputFormatter(5)];
      // }width: borderWidth
    } else if (widget.inputType == InputType.url) {
      return [
        FilteringTextInputFormatter.allow(RegExp(
            r"^((https?|ftp):\/\/)?([a-zA-Z0-9\-._~:/?#[\]@!$&'()*+,;=%]+(\.[a-zA-Z]{2,6})?)(:[0-9]{1,5})?(\/[a-zA-Z0-9\-._~:/?#[\]@!$&'()*+,;=%]*)?$"))
      ];
    } else {
      return [
        TextInputFormatter.withFunction((oldValue, newValue) => newValue)
      ];
    }
  }

  // text style for text input
  TextStyle getTextStyle() {
    return TextStyle(
      color: widget.enabled ? widget.textColor : widget.disableColor,
      fontSize: widget.fontSize,
      fontWeight: widget.fontWeight,
      fontFeatures: const [FontFeature.proportionalFigures()],
    );
  }

  TextStyle getErrorTextStyle() {
    return TextStyle(
      color: widget.errorColor,
      fontSize: widget.errorFontSize,
      fontWeight: widget.errorFontWeight,
      fontFeatures: const [FontFeature.proportionalFigures()],
    );
  }

  TextStyle getHintTextStyle() {
    return TextStyle(
      color: widget.hintTextColor,
      fontSize: widget.fontSize,
      fontWeight: widget.fontWeight,
      fontFeatures: const [FontFeature.proportionalFigures()],
    );
  }

  // return input type for setting keyboard
  TextInputType getInputType() {
    switch (widget.inputType) {
      case InputType.Text:
        return TextInputType.text;
      case InputType.Email:
        return TextInputType.emailAddress;
      case InputType.BulkEmail:
        return TextInputType.text;
      case InputType.BulkNumber:
        return TextInputType.text;
      case InputType.Number:
        return TextInputType.number;
      case InputType.PaymentCard:
        return TextInputType.number;
      case InputType.CardExpiry:
        return TextInputType.number;
      case InputType.Amount:
        return const TextInputType.numberWithOptions(
            signed: true, decimal: true);
      case InputType.Percentage:
        return const TextInputType.numberWithOptions(
            signed: true, decimal: true);
      case InputType.Textarea:
        return TextInputType.multiline;
      case InputType.Tel:
        return TextInputType.number;
      case InputType.Pin:
        return TextInputType.number;
      case InputType.url:
        return TextInputType.url;
      default:
        return TextInputType.text;
    }
  }

  // get max length of text
  getMaxLength() {
    switch (widget.inputType) {
      case InputType.Text:
        return null;
      case InputType.Email:
        return 36;
      case InputType.Number:
        return 11;
      case InputType.Password:
        return 24;
      case InputType.Pin:
        return 24;
      case InputType.PaymentCard:
        return 19;
      case InputType.Tel:
        return 11;
      default:
        return null;
    }
  }

  getSuffixIcon() {
    return IconButton(
        onPressed: () {
          _isVisibility = !_isVisibility;
          setState(() {});
        },
        icon: _isVisibility
            ? RSVGIcon(
          imageName: 'visibility_off',
          imagePath: 'svg',
          color: ColorConstants.black35,
        )
            : RSVGIcon(
          imageName: 'visibility',
          imagePath: 'svg',
          color: ColorConstants.black35,
        )
      // ? Icon(
      //     Icons.visibility_off,
      //     size: widget.suffixIconSize,
      //     color: widget.suffixIconColor,
      //   )
      // : Icon(
      //     Icons.visibility,
      //     size: widget.suffixIconSize,
      //     color: widget.suffixIconColor,
      //   ),
    );
  }

  TextInputType getKeyboardType() {
    switch (widget.inputType) {
      case InputType.Text:
        return TextInputType.multiline;
      case InputType.Email:
        return TextInputType.emailAddress;
      case InputType.Number:
        return const TextInputType.numberWithOptions(
            decimal: false, signed: true);
      case InputType.Tel:
        return TextInputType.phone;
      case InputType.Amount:
        return const TextInputType.numberWithOptions(decimal: true);
      case InputType.PaymentCard:
        return TextInputType.number;
      case InputType.CardExpiry:
        return TextInputType.number;
      case InputType.Pin:
        return TextInputType.number;
      case InputType.url:
        return TextInputType.url;
      default:
        return TextInputType.multiline;
    }
  }

  String checkValidationStatus(
      {String val = '',
        bool validationIsRequired = false,
        InputType? type,
        TextEditingController? textController,
        String? errorMessage}) {
    if (validationIsRequired == true) {
      if (type == InputType.Text) {
        _isValidate = val.isEmpty;
        if (_isValidate == true) {
          validationMessage = widget.errorMessage ?? 'Field cannot be empty';
        } else {
          validationMessage = '';
        }
      } else if (type == InputType.Textarea) {
        _isValidate = val.isEmpty;
        if (_isValidate == true) {
          validationMessage = widget.errorMessage ?? 'Field cannot be empty';
        } else {
          validationMessage = '';
        }
      } else if (type == InputType.BulkEmail) {
        List<String> emails = val.split(",");

        for (String element in emails) {
          _isValidate = isValidEmail(element);
          if (element.isEmpty) {
            validationMessage = 'Please fill in this field';
            break;
          } else if (_isValidate == true) {
            validationMessage = 'Please enter a valid email address';
            break;
          } else {
            validationMessage = '';
          }
        }
      } else if (type == InputType.Email) {
        _isValidate = isValidEmail(val);
        if (val.isEmpty) {
          validationMessage =
          'Please fill in this field'; //'Please Enter a Valid Email Address'; /*widget.errorMessage ?? 'Please fill in this field';*/
        } else if (_isValidate == true) {
          validationMessage =
              widget.errorMessage ?? 'Please Enter a Valid Email Address';
        } else {
          validationMessage = '';
        }
      } else if (type == InputType.Number) {
        if (widget.numberValidationType == 'min') {
          _isValidate = (val.length < widget.minLength!.toInt());
        } else {
          _isValidate = !(val.length == widget.maxLength);
        }
        if (val.isEmpty) {
          validationMessage =
              widget.errorMessage ?? 'Please fill in this field';
        } else if (_isValidate == true) {
          validationMessage =
              widget.errorMessage ?? 'Contact Number is not valid';
        } else {
          validationMessage = '';
        }
      } else if (type == InputType.BulkNumber) {
        List<String> numbers = val.split(",");

        for (String element in numbers) {
          String number = element.trim();
          if (number.isNotEmpty) {
            if (number.substring(0, 1) == '0') {
              number = number.substring(1);
            }
          }
          _isValidate = !(number.length == 10);
          if (number.isEmpty) {
            validationMessage =
            'Please Provide Your Telephone Number'; // Locales.string(context, 'please_provide_your_telephone_number');
            break;
          } else if (_isValidate == true) {
            validationMessage = widget.customErrorMessage ??
                'Please Provide Your Telephone Number'; // Locales.string(context, 'please_provide_your_telephone_number');
            break;
          } else {
            validationMessage = '';
          }
        }
      } else if (type == InputType.Tel) {
        if (val.isNotEmpty) {
          if (val.substring(0, 1) == '0') {
            val = val.substring(1);
          }
        }
        //_isValidate = !(val.length > 9 && val.length < 12);
        bool _getIsValidate(val) {
          bool returnValue = true;
          if (val.length == 10) {
            returnValue = false;
          } else if (val.length == 11 && val[0] == '0') {
            returnValue = false;
          }
          return returnValue;
        }

        _isValidate = _getIsValidate(val);
        if (val.isEmpty) {
          validationMessage =
              widget.errorMessage ?? 'Please fill in this field';
        } else if (_isValidate == true) {
          validationMessage = widget.customErrorMessage ??
              'Please Provide Your Telephone Number'; // Locales.string(context, 'please_provide_your_telephone_number');
        } else {
          validationMessage = '';
        }
      } else if (type == InputType.Amount) {
        if (widget.numberValidationType == 'min') {
          _isValidate = (val.length < widget.minLength!.toInt());
        } else {
          _isValidate = !(val.length == widget.maxLength);
        }
        if (val.isEmpty) {
          validationMessage =
              widget.errorMessage ?? 'Please fill in this field';
        } else if (_isValidate == true) {
          validationMessage =
              widget.errorMessage ?? 'Please fill in this field';
        } else {
          validationMessage = '';
        }
      } else if (type == InputType.Percentage) {
        if (widget.numberValidationType == 'min') {
          _isValidate = (val.length < widget.minLength!.toInt());
        } else {
          _isValidate = !(val.length == widget.maxLength);
        }
        if (val.isEmpty) {
          validationMessage =
              widget.errorMessage ?? 'Please fill in this field';
        } else if (_isValidate == true) {
          validationMessage =
              widget.errorMessage ?? 'Please fill in this field';
        } else {
          validationMessage = '';
        }
      } else if (widget.inputType == InputType.Password ||
          widget.inputType == InputType.Pin) {
        //password validation
        if (widget.recheck == false) {
          if (widget.passwordValidationType == 'min') {
            _isValidate = (val.length < widget.minLength!.toInt());
          } else {
            _isValidate = !(val.length == widget.maxLength);
          }

          if (_isValidate == true) {
            if (val.isEmpty == true) {
              validationMessage =
                  widget.errorMessage ?? 'Password is not valid';
            } else {
              validationMessage = widget.customErrorMessage ??
                  'Password should be minimum 6 digit long';
            }
            //validationMessage = widget.errorMessage ?? 'Password is not valid';
          } else {
            validationMessage = '';
          }
        }
      } else if (widget.inputType == InputType.PaymentCard) {
        //payment card validation
        _isValidate = !(val.length == 19);
        if (val.isEmpty) {
          validationMessage =
              widget.errorMessage ?? "Please fill in this field";
        } else if (_isValidate == true) {
          validationMessage =
              widget.errorMessage ?? 'Card number must be 16 digits';
        } else {
          validationMessage = '';
        }
      } else if (widget.inputType == InputType.CardExpiry) {
        _isValidate = !(val.length == 5);
        if (val.isEmpty) {
          validationMessage =
              widget.errorMessage ?? "Please fill in this field";
        } else if (_isValidate == true) {
          validationMessage = widget.errorMessage ?? 'Enter valid expiry date';
        } else if (val.length == 5) {
          try {
            if ((int.parse(val.toString().split("/")[0]) > 12)) {
              validationMessage = 'Enter valid expiry months';
            }
            //  else if (int.parse(val.toString().split("/")[1])==int.parse(Globals.current_YearLast2digit)) {
            //   if(int.parse(val.toString().split("/")[0])<int.parse((Globals.current_month2digit))){
            //     validationMessage = 'Enter valid expiry date';
            //   }else {
            //     validationMessage = '';
            //   }
            // }
            else {
              // if (int.parse(val.toString().split("/")[1]) < int.parse(Globals.current_YearLast2digit)) {
              //   validationMessage = 'Enter valid expiry year';
              // } else {
              //   validationMessage = '';
              // }
              validationMessage = '';
            }
          } catch (e) {
            validationMessage =
                widget.errorMessage ?? 'Enter valid expiry date';
          }
        } else {
          validationMessage = '';
        }
      }
    }
    return validationMessage;
  }

  getValidator() {
    if (widget.defaultValidator ?? false) {
      return widget.validator;
    } else {
      if (widget.isValidationRequired) {
        return (v) {
          var text = checkValidationStatus(
              validationIsRequired: widget.isValidationRequired,
              type: widget.inputType,
              val: v!,
              textController: textEditController,
              errorMessage: widget.errorMessage);
          if (text.isNotEmpty) {
            setState(() {
              validationMessage = text;
            });
            return validationMessage;
          } else {
            setState(() {
              validationMessage = "";
            });
            return null;
          }
        };
      } else {
        if (widget.isOptionalButNeedToValidate) {
          return (v) {
            if (v!.isNotEmpty) {
              var text = checkValidationStatus(
                  validationIsRequired: widget.isOptionalButNeedToValidate,
                  type: widget.inputType,
                  val: v,
                  textController: textEditController,
                  errorMessage: widget.errorMessage);
              if (text.isNotEmpty) {
                setState(() {
                  validationMessage = text;
                });
                return validationMessage;
              } else {
                setState(() {
                  validationMessage = "";
                });
                return null;
              }
            } else {
              setState(() {
                validationMessage = "";
                _isValidate = false;
              });
              return null;
            }
          };
        } else {
          return null;
        }
      }
    }
  }
}

bool isValidEmail(String val) =>
    val.isNotEmpty &&
        !RegExp(r'^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
            .hasMatch(val);
