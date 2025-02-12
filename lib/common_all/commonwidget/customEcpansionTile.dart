
import 'package:flutter/material.dart';

class CustomExpansionTile extends StatefulWidget {
  Widget child;
  Widget?leading;
  EdgeInsetsGeometry? margin;
  Matrix4? transform;
  double? width;
  Decoration? decoration;
  EdgeInsetsGeometry? contentPadding;
  bool? dense;
  List<Widget>?children;
  void Function(bool)? onExpansionChanged;
  CustomExpansionTile({Key? key,required this.child,this.leading,this.width,this.margin,this.children,this.contentPadding,this.decoration,this.dense,this.onExpansionChanged,this.transform}) : super(key: key);

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:widget.decoration,
      margin: widget.margin,
      width:widget.width,
      child:  ListTileTheme(
        contentPadding:widget.contentPadding,
        dense:widget.dense,
        child: ExpansionTile(
          initiallyExpanded: true,
          onExpansionChanged:widget.onExpansionChanged??(val){
            // val=true;
          },
          leading:widget.leading,
          title: Transform(
              transform:widget.transform??Matrix4.translationValues(0,0,0),
              child:widget.child),
          children: widget.children?? [

          ],
        ),
      ),
    );
  }
}