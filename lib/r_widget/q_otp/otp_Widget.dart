import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';


import '../r_text.dart';
import 'models/commondata.dart';
import 'models/dialog_config.dart';

/// Pin code text fields which automatically changes focus and validates

class ROtpTextField extends StatefulWidget {
  final BuildContext appContext;
  final int length;
  final bool? obscureText;
  final String? obscuringCharacter;
  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onCompleted;
  final ValueChanged<String>? onSubmitted;
  final bool isValid;
  final String? errorMessage;

  const ROtpTextField(
      {super.key,
      required this.appContext,
      required this.length,
      this.obscureText,
      this.obscuringCharacter,
      required this.onChanged,
      this.onCompleted,
      this.onSubmitted,
      this.isValid = true,
      this.errorMessage});

  @override
  _ROtpTextFieldState createState() => _ROtpTextFieldState();
}

class _ROtpTextFieldState extends State<ROtpTextField>
    with TickerProviderStateMixin {
  TextEditingController? _textEditingController;
  FocusNode? _focusNode;
  late List<String> _inputList;
  int _selectedIndex = 0;
  BorderRadius? borderRadius;

  // Whether the character has blinked
  bool _hasBlinked = false;

  // AnimationController for the error animation
  late AnimationController _controller;

  late AnimationController _cursorController;

  StreamSubscription<ErrorAnimationType>? _errorAnimationSubscription;
  bool isInErrorMode = false;

  // Animation for the error animation
  late Animation<Offset> _offsetAnimation;

  late Animation<double> _cursorAnimation;

  DialogConfig get _dialogConfig => OTPFieldData.dialogConfig == null
      ? DialogConfig()
      : DialogConfig(
          affirmativeText: OTPFieldData.dialogConfig!.affirmativeText,
          dialogContent: OTPFieldData.dialogConfig!.dialogContent,
          dialogTitle: OTPFieldData.dialogConfig!.dialogTitle,
          negativeText: OTPFieldData.dialogConfig!.negativeText);

  // PinTheme get _pinTheme => OTPFieldData.pinTheme;

  Timer? _blinkDebounce;

  TextStyle get _textStyle => const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ).merge(OTPFieldData.textStyle);

  TextStyle get _hintStyle => _textStyle
      .copyWith(
        color: OTPFieldData.disabledColor,
      )
      .merge(OTPFieldData.hintStyle);

  bool get _hintAvailable => OTPFieldData.hintCharacter != null;

  @override
  void initState() {
    // if (!kReleaseMode) {
    //   print(
    //       "IF YOU WANT TO USE COLOR FILL FOR EACH CELL THEN SET enableActiveFill = true");
    // }

    _checkForInvalidValues();
    _assignController();
    if (OTPFieldData.shape != PinCodeFieldShape.circle &&
        OTPFieldData.shape != PinCodeFieldShape.underline) {
      borderRadius = OTPFieldData.borderRadius;
    }
    _focusNode = OTPFieldData.focusNode ?? FocusNode();
    _focusNode!.addListener(() {
      setState(() {});
    }); // Rebuilds on every change to reflect the correct color on each field.
    _inputList = List<String>.filled(widget.length, "");

    _hasBlinked = true;

    _cursorController = AnimationController(
        duration: const Duration(milliseconds: 1000), vsync: this);
    _cursorAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _cursorController,
      curve: Curves.easeIn,
    ));
    _controller = AnimationController(
      duration: Duration(milliseconds: OTPFieldData.errorAnimationDuration),
      vsync: this,
    );
    _offsetAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(.1, 0.0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticIn,
    ));
    if (OTPFieldData.showCursor) {
      _cursorController.repeat();
    }

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      }
    });

    if (OTPFieldData.errorAnimationController != null) {
      _errorAnimationSubscription = OTPFieldData
          .errorAnimationController!.stream
          .listen((errorAnimation) {
        if (errorAnimation == ErrorAnimationType.shake) {
          _controller.forward();
          setState(() => isInErrorMode = true);
        }
      });
    }
    // If a default value is set in the TextEditingController, then set to UI
    if (_textEditingController!.text.isNotEmpty) {
      _setTextToInput(_textEditingController!.text);
    }
    super.initState();
  }

  // validating all the values
  void _checkForInvalidValues() {
    assert(widget.length > 0);
    assert(OTPFieldData.fieldHeight > 0);
    assert(OTPFieldData.fieldWidth > 0);
    assert(OTPFieldData.borderWidth >= 0);
    assert(_dialogConfig.affirmativeText != null &&
        _dialogConfig.affirmativeText!.isNotEmpty);
    assert(_dialogConfig.negativeText != null &&
        _dialogConfig.negativeText!.isNotEmpty);
    assert(_dialogConfig.dialogTitle != null &&
        _dialogConfig.dialogTitle!.isNotEmpty);
    assert(_dialogConfig.dialogContent != null &&
        _dialogConfig.dialogContent!.isNotEmpty);
  }

  runHapticFeedback() {
    switch (OTPFieldData.hapticFeedbackTypes) {
      case HapticFeedbackTypes.heavy:
        HapticFeedback.heavyImpact();
        break;

      case HapticFeedbackTypes.medium:
        HapticFeedback.mediumImpact();
        break;

      case HapticFeedbackTypes.light:
        HapticFeedback.lightImpact();
        break;

      case HapticFeedbackTypes.selection:
        HapticFeedback.selectionClick();
        break;

      case HapticFeedbackTypes.vibrate:
        HapticFeedback.vibrate();
        break;

      default:
        break;
    }
  }

  // Assigning the text controller, if empty assiging a new one.
  void _assignController() {
    if (OTPFieldData.controller == null) {
      _textEditingController = TextEditingController();
    } else {
      _textEditingController = OTPFieldData.controller;
    }

    _textEditingController?.addListener(() {
      if (OTPFieldData.useHapticFeedback) {
        runHapticFeedback();
      }

      if (isInErrorMode) {
        setState(() => isInErrorMode = false);
      }

      _debounceBlink();

      var currentText = _textEditingController!.text;

      if (OTPFieldData.enabled && _inputList.join("") != currentText) {
        if (currentText.length >= widget.length) {
          if (widget.onCompleted != null) {
            if (currentText.length > widget.length) {
              // removing extra text longer than the length
              currentText = currentText.substring(0, widget.length);
            }
            //  delay the onComplete event handler to give the onChange event handler enough time to complete
            Future.delayed(const Duration(milliseconds: 300),
                () => widget.onCompleted!(currentText));
          }

          if (OTPFieldData.autoDismissKeyboard) _focusNode!.unfocus();
        }
        widget.onChanged(currentText);
      }

      _setTextToInput(currentText);
    });
  }

  void _debounceBlink() {
    // set has blinked to false and back to true
    // after duration
    if (OTPFieldData.blinkWhenObscuring &&
        _textEditingController!.text.length >
            _inputList.where((x) => x.isNotEmpty).length) {
      setState(() {
        _hasBlinked = false;
      });

      if (_blinkDebounce?.isActive ?? false) {
        _blinkDebounce!.cancel();
      }

      _blinkDebounce = Timer(OTPFieldData.blinkDuration, () {
        if (mounted) {
          setState(() {
            _hasBlinked = true;
          });
        }
      });
    }
  }

  @override
  void dispose() {
    if (OTPFieldData.autoDisposeControllers) {
      _textEditingController!.dispose();
      _focusNode!.dispose();
      // if (!kReleaseMode) {
      //   print(
      //       "*** Disposing _textEditingController and _focusNode, To disable this feature please set autoDisposeControllers = false***");
      // }
    }

    _errorAnimationSubscription?.cancel();

    _cursorController.dispose();

    _controller.dispose();
    super.dispose();
  }

  // selects the right color for the field
  Color _getColorFromIndex(int index) {
    if (!OTPFieldData.enabled) {
      return OTPFieldData.disabledColor;
    }
    if (((_selectedIndex == index) ||
            (_selectedIndex == index + 1 && index + 1 == widget.length)) &&
        _focusNode!.hasFocus) {
      Color relevantSelectedColor = OTPFieldData.selectedColor;
      if (!widget.isValid) {
        relevantSelectedColor = OTPFieldData.errorBorderColor;
      }
      return relevantSelectedColor;
    } else if (_selectedIndex > index) {
      Color relevantActiveColor = OTPFieldData.activeColor;
      if (!widget.isValid) relevantActiveColor = OTPFieldData.errorBorderColor;
      return relevantActiveColor;
    }

    Color relevantInActiveColor = OTPFieldData.inactiveColor;
    if (!widget.isValid) relevantInActiveColor = OTPFieldData.errorBorderColor;
    return relevantInActiveColor;
  }

  Widget _renderPinField({
    @required int? index,
  }) {
    assert(index != null);

    bool showObscured = !OTPFieldData.blinkWhenObscuring ||
        (OTPFieldData.blinkWhenObscuring && _hasBlinked) ||
        index != _inputList.where((x) => x.isNotEmpty).length - 1;

    if (OTPFieldData.obscuringWidget != null) {
      if (showObscured) {
        if (_inputList[index!].isNotEmpty) {
          return OTPFieldData.obscuringWidget!;
        }
      }
    }

    if (_inputList[index!].isEmpty && _hintAvailable) {
      return RText(
        text: OTPFieldData.hintCharacter!,
        key: ValueKey(_inputList[index]),
        style: _hintStyle,
      );
    }

    final text = widget.obscureText ??
            OTPFieldData.obscureText &&
                _inputList[index].isNotEmpty &&
                showObscured
        ? widget.obscuringCharacter ?? OTPFieldData.obscuringCharacter
        : _inputList[index];
    return OTPFieldData.textGradient != null
        ? Gradiented(
            gradient: OTPFieldData.textGradient!,
            child: RText(
                color: OTPFieldData.textColor,
                text: text,
                key: ValueKey(_inputList[index]),
                style: _textStyle),
          )
        : RText(
            color: OTPFieldData.textColor,
            text: text,
            key: ValueKey(_inputList[index]),
            style: _textStyle,
          );
  }

// selects the right fill color for the field
  Color _getFillColorFromIndex(int index) {
    if (!OTPFieldData.enabled) {
      return OTPFieldData.disabledColor;
    }
    if (((_selectedIndex == index) ||
            (_selectedIndex == index + 1 && index + 1 == widget.length)) &&
        _focusNode!.hasFocus) {
      return OTPFieldData.selectedFillColor;
    } else if (_selectedIndex > index) {
      return OTPFieldData.activeFillColor;
    }
    return OTPFieldData.inactiveFillColor;
  }

  // selects the right shadow the field
  List<BoxShadow>? _getShadowFromIndex(int index) {
    //OTPFieldData.boxShadows
    if (!OTPFieldData.enabled) {
      return null;
    }
    if (((_selectedIndex == index) ||
            (_selectedIndex == index + 1 && index + 1 == widget.length)) &&
        _focusNode!.hasFocus) {
      return OTPFieldData.boxShadows;
    } else if (_selectedIndex > index) {
      return null;
    }
    return null;
  }

  /// Builds the widget to be shown
  Widget buildChild(int index) {
    if (((_selectedIndex == index) ||
            (_selectedIndex == index + 1 && index + 1 == widget.length)) &&
        _focusNode!.hasFocus &&
        OTPFieldData.showCursor) {
      final cursorColor = OTPFieldData.cursorColor ??
          Theme.of(widget.appContext).textSelectionTheme.cursorColor ??
          Theme.of(context).colorScheme.onSecondary;
      final cursorHeight = OTPFieldData.cursorHeight ?? _textStyle.fontSize!;

      if ((_selectedIndex == index + 1 && index + 1 == widget.length)) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: Padding(
                padding: EdgeInsets.only(left: _textStyle.fontSize! / 1.5),
                child: FadeTransition(
                  opacity: _cursorAnimation,
                  child: CustomPaint(
                    size: Size(0, cursorHeight),
                    painter: CursorPainter(
                      cursorColor: cursorColor,
                      cursorWidth: OTPFieldData.cursorWidth,
                    ),
                  ),
                ),
              ),
            ),
            _renderPinField(
              index: index,
            ),
          ],
        );
      } else {
        return Center(
          child: FadeTransition(
            opacity: _cursorAnimation,
            child: CustomPaint(
              size: Size(0, cursorHeight),
              painter: CursorPainter(
                cursorColor: cursorColor,
                cursorWidth: OTPFieldData.cursorWidth,
              ),
            ),
          ),
        );
      }
    }
    return _renderPinField(
      index: index,
    );
  }

  Future<void> _showPasteDialog(String pastedText) {
    final formattedPastedText = pastedText
        .trim()
        .substring(0, min(pastedText.trim().length, widget.length));

    final defaultPastedTextStyle = TextStyle(
      fontWeight: FontWeight.bold,
      color: Theme.of(context).colorScheme.onSecondary,
    );

    return showDialog(
      context: context,
      useRootNavigator: true,
      builder: (context) => _dialogConfig.platform == Platform.iOS
          ? CupertinoAlertDialog(
              title: RText(
                text: _dialogConfig.dialogTitle!,
                style: AppThemes.frontStyle14(),
              ),
              content: RichText(
                text: TextSpan(
                  text: _dialogConfig.dialogContent,
                  style: TextStyle(
                    color: Theme.of(context).textTheme.labelLarge!.color,
                  ),
                  children: [
                    TextSpan(
                      text: formattedPastedText,
                      style: OTPFieldData.pastedTextStyle ??
                          defaultPastedTextStyle,
                    ),
                    TextSpan(
                      text: "?",
                      style: TextStyle(
                        color: Theme.of(context).textTheme.labelLarge!.color,
                      ),
                    )
                  ],
                ),
              ),
              actions: _getActionButtons(formattedPastedText),
            )
          : AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              title: RText(
                text: _dialogConfig.dialogTitle!,
                style: AppThemes.frontStyle14(),
              ),
              content: RichText(
                text: TextSpan(
                  text: _dialogConfig.dialogContent,
                  style: TextStyle(
                      color: Theme.of(context).textTheme.labelLarge!.color),
                  children: [
                    TextSpan(
                      text: formattedPastedText,
                      style: OTPFieldData.pastedTextStyle ??
                          defaultPastedTextStyle,
                    ),
                    TextSpan(
                      text: " ?",
                      style: TextStyle(
                        color: Theme.of(context).textTheme.labelLarge!.color,
                      ),
                    )
                  ],
                ),
              ),
              actions: _getActionButtons(formattedPastedText),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var textField = Directionality(
      textDirection: OTPFieldData.errorTextDirection,
      child: Padding(
        padding: OTPFieldData.errorTextMargin,
        child: TextFormField(
          textInputAction: OTPFieldData.textInputAction,
          controller: _textEditingController,
          focusNode: _focusNode,
          enabled: OTPFieldData.enabled,
          maxLength: widget.length,
          autofillHints: OTPFieldData.enablePinAutofill && OTPFieldData.enabled
              ? <String>[AutofillHints.oneTimeCode]
              : null,
          autofocus: OTPFieldData.autoFocus,
          autocorrect: false,
          keyboardType: OTPFieldData.keyboardType,
          keyboardAppearance: OTPFieldData.keyboardAppearance,
          textCapitalization: OTPFieldData.textCapitalization,
          // validator: OTPFieldData.validator,
          onSaved: OTPFieldData.onSaved,
          autovalidateMode: OTPFieldData.autoValidateMode,
          inputFormatters: OTPFieldData.inputFormatters,
          // trigger on the complete event handler from the keyboard
          onFieldSubmitted: widget.onSubmitted,
          enableInteractiveSelection: false,
          showCursor: false,
          // using same as background color so tha it can blend into the view
          cursorWidth: 0.01,
          decoration: InputDecoration(
            counterText: "",
            contentPadding: const EdgeInsets.all(0),
            border: InputBorder.none,
            fillColor: OTPFieldData.backgroundColor,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
          ),
          style: const TextStyle(
            color: Colors.transparent,
            height: .01,
            fontSize: kIsWeb
                ? 1
                : 0.01, // it is a hidden textfield which should remain transparent and extremely small
          ),
          scrollPadding: OTPFieldData.scrollPadding,
          readOnly: OTPFieldData.readOnly,
        ),
      ),
    );

    return SlideTransition(
      position: _offsetAnimation,
      child: Visibility(
        visible: widget.isValid,
        replacement: Column(
          children: [
            getOtpField(textField),
            Container(
                margin: OTPFieldData.errorTextSpace,
                child: RText(
                    text: widget.errorMessage ?? OTPFieldData.errorMessage,
                    style: OTPFieldData.errorTextStyle,
                    color: OTPFieldData.errorTextColor)),
          ],
        ),
        child: getOtpField(textField),
      ),
    );
  }

  Container getOtpField(Directionality textField) {
    return Container(
      margin: OTPFieldData.fieldOuterPadding,
      // adding the extra space at the bottom to show the error text from validator
      height: OTPFieldData.fieldHeight,
      color: OTPFieldData.backgroundColor,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          AbsorbPointer(
            // this is a hidden textfield under the pin code fields.
            absorbing: true, // it prevents on tap on the text field
            child: OTPFieldData.useExternalAutoFillGroup
                ? textField
                : AutofillGroup(
                    onDisposeAction: OTPFieldData.onAutoFillDisposeAction,
                    child: textField,
                  ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: () {
                if (OTPFieldData.onTap != null) OTPFieldData.onTap!();
                _onFocus();
              },
              onLongPress: OTPFieldData.enabled
                  ? () async {
                      var data = await Clipboard.getData("text/plain");
                      if (data?.text?.isNotEmpty ?? false) {
                        if (OTPFieldData.beforeTextPaste != null) {
                          if (OTPFieldData.beforeTextPaste!(data!.text)) {
                            _showPasteDialog(data.text!);
                          }
                        } else {
                          _showPasteDialog(data!.text!);
                        }
                      }
                    }
                  : null,
              child: Row(
                mainAxisAlignment: OTPFieldData.mainAxisAlignment,
                children: _generateFields(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _generateFields() {
    var result = <Widget>[];
    for (int i = 0; i < widget.length; i++) {
      result.add(
        Container(
          padding:
              EdgeInsets.only(left: i == 0 ? 0 : OTPFieldData.fieldMiddleSpace),
          child: AnimatedContainer(
            curve: OTPFieldData.animationCurve,
            duration: OTPFieldData.animationDuration,
            width: OTPFieldData.fieldWidth,
            height: OTPFieldData.fieldHeight,
            decoration: BoxDecoration(
              color: OTPFieldData.enableActiveFill
                  ? _getFillColorFromIndex(i)
                  : Colors.transparent,
              boxShadow: _getShadowFromIndex(i),
              shape: OTPFieldData.shape == PinCodeFieldShape.circle
                  ? BoxShape.circle
                  : BoxShape.rectangle,
              borderRadius: borderRadius,
              border: OTPFieldData.shape == PinCodeFieldShape.underline
                  ? Border(
                      bottom: BorderSide(
                        color: _getColorFromIndex(i),
                        width: OTPFieldData.borderWidth,
                      ),
                    )
                  : Border.all(
                      color: _getColorFromIndex(i),
                      width: OTPFieldData.borderWidth,
                    ),
            ),
            child: Center(
              child: OTPFieldData.animatedFocus
                  ? AnimatedSwitcher(
                      switchInCurve: OTPFieldData.animationCurve,
                      switchOutCurve: OTPFieldData.animationCurve,
                      duration: OTPFieldData.animationDuration,
                      transitionBuilder: (child, animation) {
                        if (OTPFieldData.animationType == AnimationType.scale) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        } else if (OTPFieldData.animationType ==
                            AnimationType.fade) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        } else if (OTPFieldData.animationType ==
                            AnimationType.none) {
                          return child;
                        } else {
                          return SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, .5),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          );
                        }
                      },
                      child: buildChild(i),
                    )
                  : buildChild(i),
            ),
          ),
        ),
      );
    }
    return result;
  }

  void _onFocus() {
    if (OTPFieldData.autoUnFocus) {
      if (_focusNode!.hasFocus &&
          MediaQuery.of(widget.appContext).viewInsets.bottom == 0) {
        _focusNode!.unfocus();
        Future.delayed(
            const Duration(microseconds: 1), () => _focusNode!.requestFocus());
      } else {
        _focusNode!.requestFocus();
      }
    } else {
      _focusNode!.requestFocus();
    }
  }

  void _setTextToInput(String data) async {
    var replaceInputList = List<String>.filled(widget.length, "");

    for (int i = 0; i < widget.length; i++) {
      replaceInputList[i] = data.length > i ? data[i] : "";
    }

    if (mounted) {
      setState(() {
        _selectedIndex = data.length;
        _inputList = replaceInputList;
      });
    }
  }

  List<Widget> _getActionButtons(String pastedText) {
    var resultList = <Widget>[];
    if (_dialogConfig.platform == Platform.iOS) {
      resultList.addAll([
        CupertinoDialogAction(
          child: RText(
              text: _dialogConfig.negativeText!,
              style: AppThemes.frontStyle14()),
          onPressed: () {
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
        CupertinoDialogAction(
          child: RText(
            text: _dialogConfig.affirmativeText!,
            style: AppThemes.frontStyle14(),
          ),
          onPressed: () {
            _textEditingController!.text = pastedText;
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
      ]);
    } else {
      resultList.addAll([
        TextButton(
          child: RText(
            text: _dialogConfig.negativeText!,
            style: AppThemes.frontStyle14(),
          ),
          onPressed: () {
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
        TextButton(
          child: RText(
            text: _dialogConfig.affirmativeText!,
            style: AppThemes.frontStyle14(),
          ),
          onPressed: () {
            _textEditingController!.text = pastedText;
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
      ]);
    }
    return resultList;
  }
}

enum PinCodeFieldShape { box, underline, circle }

enum ErrorAnimationType { shake }
