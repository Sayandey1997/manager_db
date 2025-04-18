import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


import 'r_widget_util.dart';

class RText extends StatefulWidget {
  String text;
  TextStyle? style;
  Color? color;
  Color? bgColor;
  int? maxLines;
  final TextDirection? textDirection;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  double? fontSize;
  final FontWeight? fontWeight;
  double? padding;
  double? paddingLeft;
  double? paddingTop;
  double? paddingRight;
  double? paddingBottom;
  double? margin;
  double? marginLeft;
  double? marginTop;
  double? marginRight;
  double? marginBottom;
  double? height;
  double? width;
  Alignment? alignment;
  bool? softWrap=false;

  RText({
    super.key,
    required this.text,
    this.style,
    this.maxLines,
    this.textDirection,
    this.textAlign,
    this.overflow,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.bgColor,
    this.padding,
    this.paddingLeft,
    this.paddingRight,
    this.paddingBottom,
    this.paddingTop,
    this.margin,
    this.marginLeft,
    this.marginBottom,
    this.marginRight,
    this.marginTop,
    this.height,
    this.width,
    this.alignment,
    this.softWrap,
  });

  @override
  _RTextState createState() => _RTextState();
}

class _RTextState extends State<RText> {
  @override
  Widget build(BuildContext context) {
    return buildText();
  }

  Widget buildText() {
    return Container(
      alignment: widget.alignment,
      height: widget.height,
      width: widget.width,
      color: widget.bgColor,
      margin: getMargin(
        margins: widget.margin,
        marginBottom: widget.marginBottom,
        marginLeft: widget.marginLeft,
        marginRight: widget.marginRight,
        marginTop: widget.marginTop,
      ),
      padding: getPadding(
        paddings: widget.padding,
        paddingBottom: widget.paddingBottom,
        paddingLeft: widget.paddingLeft,
        paddingRight: widget.paddingRight,
        paddingTop: widget.paddingTop,
      ),
      child: Text(
        widget.text,
        style: getFontStyle(widget.fontSize, widget.fontWeight, widget.color, widget.style),
        key: widget.key,
        maxLines: widget.maxLines,
        textDirection: widget.textDirection,
        textAlign: widget.textAlign,
        overflow: widget.overflow,
        softWrap: widget.softWrap,
      ),
    );
  }

// void _onSelected(Bloc qEditorBloc) {
//   setState(() {
//     if (widget.widgetNode?.selected == true) {
//       widget.widgetNode?.selected = false;
//       qEditorBloc.add(RefreshWidget());
//     } else {
//       findWidgetAndSelected(qEditorBloc.state);
//       widget.widgetNode?.selected = true;
//       qEditorBloc.add(RefreshWidget());
//     }
//   });
// }
}

class QHyperLinkText extends StatefulWidget {
  final String text;
  TextStyle? style;
  final Color? color;
  final Color? bgColor;
  final int? maxLines;
  final TextDirection? textDirection;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final double? fontSize;
  final FontWeight? fontWeight;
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
  final double? height;
  final double? width;
  final Alignment? alignment;

/*


   3.⁠ ⁠Text Decoration

   5.⁠ ⁠⁠Padding
   6.⁠ ⁠⁠Margin
   7.⁠ ⁠⁠Position
   8.⁠ ⁠⁠Stack/z-index
   9.⁠ ⁠⁠border type
  10.⁠ ⁠⁠border size
  11.⁠ ⁠⁠border radius
  12.⁠ ⁠⁠box shadow
  13.⁠ ⁠⁠width
  14.⁠ ⁠⁠height
*/

  QHyperLinkText({
    super.key,
    required this.text,
    this.style,
    this.maxLines,
    this.textDirection,
    this.textAlign,
    this.overflow,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.bgColor,
    this.padding,
    this.paddingLeft,
    this.paddingRight,
    this.paddingBottom,
    this.paddingTop,
    this.margin,
    this.marginLeft,
    this.marginBottom,
    this.marginRight,
    this.marginTop,
    this.height,
    this.width,
    this.alignment,
  });

  @override
  _QHyperLinkTextState createState() => _QHyperLinkTextState();
}

class _QHyperLinkTextState extends State<QHyperLinkText> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width,
      color: widget.bgColor,
      alignment: widget.alignment,
      margin: getMargin(),
      padding: getPadding(),
      child: RichText(
        text: TextSpan(
          text: widget.text,
          style: getFontStyle(widget.fontSize, widget.fontWeight, widget.color, widget.style),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              _launchUrl(widget.text);
            },
        ),
        key: widget.key,
        maxLines: widget.maxLines,
        textDirection: widget.textDirection,
        textAlign: widget.textAlign ?? TextAlign.start,
        overflow: widget.overflow ?? TextOverflow.clip,
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }
/*TextStyle getFontStyle() {
    TextStyle style=TextStyle(
      fontFamily: TextStyleTypography.fontFamily,
      fontStyle: FontStyle.normal,
      fontWeight: widget.fontWeight??FontWeight.w400,
      fontSize: widget.fontSize??14,
      color: widget.color??TextStyleTypography.NTypoColor,
    );
    if(widget.style!=null) {
      style= widget.style!.copyWith(color: widget.color,fontSize: widget.fontSize,fontWeight:widget.fontWeight, fontFamily: TextStyleTypography.fontFamily,);
    }
    return style;
  }*/

/* EdgeInsets getMargin() {
    var margin=const EdgeInsets.all(0);
    if(widget.margin!=null) {
      margin=EdgeInsets.all(widget.margin!);
    }

    if(widget.marginLeft!=null||widget.marginRight!=null||widget.marginTop!=null||widget.marginBottom!=null){
      margin=EdgeInsets.only(
          left: widget.marginLeft??0,
          right: widget.marginRight??0,
          top: widget.marginTop??0,
          bottom: widget.marginBottom??0
      );
    }
    return margin;
  }

  EdgeInsets getPadding() {
    var padding=const EdgeInsets.all(0);
    if(widget.padding!=null) {
      padding=EdgeInsets.all(widget.padding!);
    }
    if(widget.paddingLeft!=null||widget.paddingRight!=null||widget.paddingTop!=null||widget.paddingBottom!=null){
      padding=EdgeInsets.only(
          left: widget.paddingLeft??0,
          right: widget.paddingLeft??0,
          top: widget.paddingTop??0,
          bottom: widget.paddingBottom??0
      );
    }
    return padding;
  }*/
}
