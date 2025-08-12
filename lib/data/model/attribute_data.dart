
import 'package:equatable/equatable.dart';

class AttributeData  extends Equatable{
  String? cmsStyleMasterId;
  String? cmsStyleMasterParentId;
  String? isCategory;
  String? cmsStyleMasterLabel;
  String? cmsStyleMasterAttr;
  String? cmsStyleMasterVal;
  String? cmsStyleMasterUnit;
  String? cmsStyleMasterOrder;
  String? cmsStyleMasterIcon;
  List<AttributeData>? items;
  List<AttributeData>? cats;

  AttributeData(
      {this.cmsStyleMasterId,
      this.cmsStyleMasterParentId,
      this.isCategory,
      this.cmsStyleMasterLabel,
      this.cmsStyleMasterAttr,
      this.cmsStyleMasterVal,
      this.cmsStyleMasterUnit,
      this.cmsStyleMasterOrder,
      this.cmsStyleMasterIcon,
      this.items,
      this.cats});

  AttributeData.fromJson(Map<String, dynamic> json) {
    cmsStyleMasterId = json['cms_style_master_Id'];
    cmsStyleMasterParentId = json['cms_style_master_Parent_Id'];
    isCategory = json['is_category'];
    cmsStyleMasterLabel = json['cms_style_master_Label'];
    cmsStyleMasterAttr = json['cms_style_master_Attr'];
    cmsStyleMasterVal = json['cms_style_master_Val'];
    cmsStyleMasterUnit = json['cms_style_master_Unit'];
    cmsStyleMasterOrder = json['cms_style_master_Order'];
    cmsStyleMasterIcon = json['cms_style_master_Icon'];
    if (json['items'] != null) {
      items = <AttributeData>[];
      json['items'].forEach((v) {
        items!.add( AttributeData.fromJson(v));
      });
    }
    if (json['cats'] != null) {
      cats = <AttributeData>[];
      json['cats'].forEach((v) {
        cats!.add(AttributeData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cms_style_master_Id'] = this.cmsStyleMasterId;
    data['cms_style_master_Parent_Id'] = this.cmsStyleMasterParentId;
    data['is_category'] = this.isCategory;
    data['cms_style_master_Label'] = this.cmsStyleMasterLabel;
    data['cms_style_master_Attr'] = this.cmsStyleMasterAttr;
    data['cms_style_master_Val'] = this.cmsStyleMasterVal;
    data['cms_style_master_Unit'] = this.cmsStyleMasterUnit;
    data['cms_style_master_Order'] = this.cmsStyleMasterOrder;
    data['cms_style_master_Icon'] = this.cmsStyleMasterIcon;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    if (this.cats != null) {
      data['cats'] = this.cats!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  List<Object?> get props => [
    cmsStyleMasterId,
    cmsStyleMasterParentId,
    isCategory,
    cmsStyleMasterLabel,
    cmsStyleMasterAttr,
    cmsStyleMasterVal,
    cmsStyleMasterUnit,
    cmsStyleMasterOrder,
    cmsStyleMasterIcon,
    items,
    cats,
  ];
  /// copyWith 
  AttributeData copyWith({
    String? cmsStyleMasterId,
    String? cmsStyleMasterParentId,
    String? isCategory,
    String? cmsStyleMasterLabel,
    String? cmsStyleMasterAttr,
    String? cmsStyleMasterVal,
    String? cmsStyleMasterUnit,
    String? cmsStyleMasterOrder,
    String? cmsStyleMasterIcon,
    List<AttributeData>? items,
    List<AttributeData>? cats,
  }) {
    return AttributeData(
      cmsStyleMasterId: cmsStyleMasterId ?? this.cmsStyleMasterId,
      cmsStyleMasterParentId: cmsStyleMasterParentId ?? this.cmsStyleMasterParentId,
      isCategory: isCategory ?? this.isCategory,
      cmsStyleMasterLabel: cmsStyleMasterLabel ?? this.cmsStyleMasterLabel,
      cmsStyleMasterAttr: cmsStyleMasterAttr ?? this.cmsStyleMasterAttr,
      cmsStyleMasterVal: cmsStyleMasterVal ?? this.cmsStyleMasterVal,
      cmsStyleMasterUnit: cmsStyleMasterUnit ?? this.cmsStyleMasterUnit,
      cmsStyleMasterOrder: cmsStyleMasterOrder ?? this.cmsStyleMasterOrder,
      cmsStyleMasterIcon: cmsStyleMasterIcon ?? this.cmsStyleMasterIcon,
      items: items ?? this.items,
      cats: cats ?? this.cats,
    );
  }
}

