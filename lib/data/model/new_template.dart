/*
import 'package:equatable/equatable.dart';
import 'package:website_builder/core/q_editor/models/widget_node.dart';

import 'new_default_attribute.dart';


class NewTemplateData extends Equatable {
  final String? groupName;
 final  List<WebDesignModel>? groupValue;

  const NewTemplateData({this.groupName, this.groupValue});


  @override
  List<Object?> get props => [groupName, groupValue];

  // NewTemplateData.fromJson(Map<String, dynamic> json) {
  //   groupName = json['group_name'];
  //   if (json['group_value'] != null) {
  //     groupValue = <WebDesignModel>[];
  //     json['group_value'].forEach((v) {
  //       groupValue!.add(WebDesignModel.fromJson(v));
  //     });
  //   }
  // }
  NewTemplateData.fromJson(Map<String, dynamic> json)
      : groupName = json['group_name'],
        groupValue = (json['group_value'] as List?)
            ?.map((e) => WebDesignModel.fromJson(e))
            .toList();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['group_name'] = groupName;
    if (groupValue != null) {
      data['group_value'] = groupValue!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WebDesignModel extends Equatable {
final String? webdesignId;
final String? webdesignParentId;
final String? webdesignSection;
final String? webdesignName;
final String? webdesignType;
final String? webdesignPreviewImage;
 final String? webdesignColumns;
  // String? webdesignAttrs;
 final String? webdesignCss;
 final String? webdesignOrder;
 final String? webdesignLayoutParentId;
 final String? webdesignLayoutName;
 final String? webdesignLayoutOrder;
 final List<WebdesignDefaultAtair>? webdesignDesigns;
 final WebdesignDefaultAtair? widgetNode;
 final String? isShowing;
  const WebDesignModel({
      this.webdesignId,
      this.webdesignParentId,
      this.webdesignSection,
      this.webdesignName,
      this.webdesignType,
      this.webdesignPreviewImage,
      this.webdesignColumns,
      // this.webdesignAttrs,
      this.webdesignCss,
      this.webdesignOrder,
      this.webdesignLayoutParentId,
      this.webdesignLayoutName,
      this.webdesignLayoutOrder,
      this.webdesignDesigns,
      this.widgetNode,this.isShowing});


  @override
  List<Object?> get props => [
    webdesignId,
    webdesignParentId,
    webdesignSection,
    webdesignName,
    webdesignType,
    webdesignPreviewImage,
    webdesignColumns,
    // webdesignAttrs,
    webdesignCss,
    webdesignOrder,
    webdesignLayoutParentId,
    webdesignLayoutName,
    webdesignLayoutOrder,
    webdesignDesigns,
    widgetNode,
    isShowing
  ];

  // WebDesignModel.fromJson(Map<String, dynamic> json) {
  //   webdesignId = json['webdesign_Id'];
  //   webdesignParentId = json['webdesign_Parent_Id'];
  //   webdesignSection = json['webdesign_Section'];
  //   webdesignName = json['webdesign_Name'];
  //   webdesignType = json['webdesign_Type'];
  //   webdesignPreviewImage = json['webdesign_Preview_Image'];
  //   webdesignColumns = json['webdesign_Columns'];
  //   // webdesignAttrs = json['webdesign_Attrs'];
  //   webdesignCss = json['webdesign_Css'];
  //   webdesignOrder = json['webdesign_Order'];
  //   webdesignLayoutParentId = json['webdesign_Layout_Parent_Id'];
  //   webdesignLayoutName = json['webdesign_Layout_Name'];
  //   webdesignLayoutOrder = json['webdesign_Layout_Order'];
  //   if (json['webdesign_Designs'] != null) {
  //     webdesignDesigns = <WidgetNode>[];
  //     json['webdesign_Designs'].forEach((v) {
  //       webdesignDesigns!.add( WidgetNode.fromJson(v));
  //     });
  //   }
  //   WidgetNode = json['webdesign_Default_Attrs'] != null
  //       ?  WebdesignDefaultAtair.fromJson(json['webdesign_Default_Attrs'])
  //       : null;
  // }
  WebDesignModel.fromJson(Map<String, dynamic> json)
      : webdesignId = json['webdesign_Id'],
        webdesignParentId = json['webdesign_Parent_Id'],
        webdesignSection = json['webdesign_Section'],
        webdesignName = json['webdesign_Name'],
        webdesignType = json['webdesign_Type'],
        webdesignPreviewImage = json['webdesign_Preview_Image'],
        webdesignColumns = json['webdesign_Columns'],
        // webdesignAttrs = json['webdesign_Attrs'],
        webdesignCss = json['webdesign_Css'],
        webdesignOrder = json['webdesign_Order'],
        webdesignLayoutParentId = json['webdesign_Layout_Parent_Id'],
        webdesignLayoutName = json['webdesign_Layout_Name'],
        webdesignLayoutOrder = json['webdesign_Layout_Order'],
        webdesignDesigns = (json['webdesign_Designs'] as List?)
            ?.map((e) => WebdesignDefaultAtair.fromJson(e))
            .toList(),
        widgetNode = json['webdesign_Default_Attrs'] != null
            ? WebdesignDefaultAtair.fromJson(json['webdesign_Default_Attrs'])
            : null,
        isShowing=json['is_show'];


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['webdesign_Id'] = webdesignId;
    data['webdesign_Parent_Id'] = webdesignParentId;
    data['webdesign_Section'] = webdesignSection;
    data['webdesign_Name'] = webdesignName;
    data['webdesign_Type'] = webdesignType;
    data['webdesign_Preview_Image'] = webdesignPreviewImage;
    data['webdesign_Columns'] = webdesignColumns;
    // data['webdesign_Attrs'] = this.webdesignAttrs;
    data['webdesign_Css'] = webdesignCss;
    data['webdesign_Order'] = webdesignOrder;
    data['webdesign_Layout_Parent_Id'] = webdesignLayoutParentId;
    data['webdesign_Layout_Name'] = webdesignLayoutName;
    data['webdesign_Layout_Order'] = webdesignLayoutOrder;
    if (webdesignDesigns != null) {
      data['webdesign_Designs'] =
          webdesignDesigns!.map((v) => v.toJson()).toList();
    }
    if (widgetNode != null) {
      data['webdesign_Default_Attrs'] = widgetNode!.toJson();
    }
    data["is_show"]= isShowing;
    return data;
  }
}
*/
