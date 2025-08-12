/*


import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:website_builder/core/q_editor/qeditor_widgets/Map/new_marker_model.dart';
import 'package:website_builder/widgets/table/table_pay_load_settings.dart';

class WebdesignDefaultAtair extends Equatable {
 final  String? type;
  final String? id;
  final String? sID;
  final String? design;
  final List<WebdesignDefaultAtair>? children;
  final List<WebdesignDefaultAtair>? dChildren;
  final EditorSettings? editorSettings;
  final WidgetDefaultData? widgetDefaultData;


  const WebdesignDefaultAtair({
    this.type,
    this.widgetDefaultData,
    this.id,
    this.sID,
    this.design,
    this.editorSettings,
    this.children,
    this.dChildren,
  });


  @override
  List<Object?> get props => [type, id, sID, widgetDefaultData, editorSettings, children, dChildren];

  factory WebdesignDefaultAtair.fromJson(Map<String, dynamic> json) {
    return WebdesignDefaultAtair(
      type: json['type'],
      id: json['id'],
      sID: json['sID'],
      design: json['design'],
      widgetDefaultData: json['widgetDefaultData'] != null ? WidgetDefaultData.fromJson(json['widgetDefaultData']) : null,
      editorSettings: json['editorSettings'] != null ? EditorSettings.fromJson(json['editorSettings']) : null,
      children: json['children'] != null ? (json['children'] as List).map((e) => WebdesignDefaultAtair.fromJson(e)).toList() : null,
      dChildren: json['dChildren'] != null ? (json['dChildren'] as List).map((e) => WebdesignDefaultAtair.fromJson(e)).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'id': id,
      'sID': sID,
      'design': design,
      'widgetDefaultData': widgetDefaultData?.toJson(),
      'editorSettings': editorSettings?.toJson(),
      'children': children?.map((e) => e.toJson()).toList(),
      'dChildren': dChildren?.map((e) => e.toJson()).toList(),
    };
  }
}

class EditorSettings  extends Equatable {
 final  bool? isSelected;
 final  bool? isHover;
 final  bool? isAnyChanged;
final   bool? isDraggable;
 final  String? wdgState;
 final  String? name;
 final  String? cmsPageId;

  const EditorSettings({
    this.isSelected,
    this.isHover,
    this.isAnyChanged,
    this.isDraggable,
    this.wdgState,
    this.name,
    this.cmsPageId,
  });

  @override
  List<Object?> get props => [isSelected, isHover, isDraggable, wdgState,isAnyChanged];
  factory EditorSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return EditorSettings();
    return EditorSettings(
      isSelected: getBool(json['isSelected'].toString()),
      isHover: getBool(json['isHover'].toString()),
      isDraggable: getBool(json['isDraggable'].toString()),
      isAnyChanged: json['isAnyChanged'],
      wdgState: json['wdgState']??'normal',
      name: json['name'],
      cmsPageId: json['cmsPageId'],
    );
  }

  Map<String, dynamic> toJson() => {
    'isSelected': isSelected,
    'isHover': isHover,
    'isAnyChanged': isAnyChanged,
    'isDraggable': isDraggable,
    'wdgState': wdgState,
    'name': name,
    'cmsPageId': cmsPageId,
  };
}

///new default attrs
class WidgetDefaultData extends Equatable {
 final  String? hintText;
 final  StyleModel? style;

  const WidgetDefaultData({this.hintText, this.style});


  @override
  List<Object?> get props => [hintText, style];

  factory WidgetDefaultData.fromJson(Map<String, dynamic> json) {
    return WidgetDefaultData(
      hintText: json['hintText'],
      style: json['style'] != null ? StyleModel.fromJson(json['style']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['hintText'] = hintText;
    if (style != null) {
      data['style'] = style!.toJson();
    }
    return data;
  }
}

class StyleModel extends Equatable {
  final Dimension? dimension;
  final Spacing? spacing;
  final PositionModel? position;
  final Background? background;
  final Layout? layout;
  final BoxDecorationModel? boxDecoration;
  final Typography? typography;
  final List<AnimationModel>? animation;
  final WdgSpecialStyleModel?  widgetSpecialStyle;


  const StyleModel({
    this.dimension,
    this.spacing,
    this.position,
    this.background,
    this.layout,
    this.boxDecoration,
    this.typography,
    this.animation,
    this.widgetSpecialStyle,
  });
  @override
  List<Object?> get props => [dimension, spacing, position, background, layout, boxDecoration, typography, animation];

  factory StyleModel.fromJson(Map<String, dynamic> json) {
    return StyleModel(
      layout: json['layout'] != null ? Layout.fromJson(json['layout']) : null,
      dimension: json['dimension'] != null ? Dimension.fromJson(json['dimension']) : null,
      spacing: json['spacing'] != null ? Spacing.fromJson(json['spacing']) : null,
      position: json['position'] != null ? PositionModel.fromJson(json['position']) : null,
      background: json['background'] != null ? Background.fromJson(json['background']) : null,
      boxDecoration: json['boxDecoration'] != null ? BoxDecorationModel.fromJson(json['boxDecoration']) : null,
      typography: json["typography"] == null ? null : Typography.fromJson(json["typography"]),
      animation: json["animation"] == null ? [] : List<AnimationModel>.from(json["animation"]!.map((x) => AnimationModel.fromJson(x))),
      widgetSpecialStyle: json['widgetSpecialStyle'] != null ? WdgSpecialStyleModel.fromJson(json['widgetSpecialStyle']) : null,


    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (layout != null) data['layout'] = layout!.toJson();
    if (dimension != null) data['dimension'] = dimension!.toJson();
    if (spacing != null) data['spacing'] = spacing!.toJson();
    if (position != null) data['position'] = position!.toJson();
    if (background != null) data['background'] = background!.toJson();
    if (boxDecoration != null) data['boxDecoration'] = boxDecoration!.toJson();
    if (widgetSpecialStyle != null) data['widgetSpecialStyle'] = widgetSpecialStyle!.toJson();
    if (typography != null) data['typography'] = typography!.toJson();
    data['animation'] = animation == null ? [] : List<dynamic>.from(animation!.map((x) => x.toJson()));

    return data;
  }
}


class FormData {
  final List<String> dropDownOptions;

  FormData({this.dropDownOptions = const []});

  /// from json (decode list from string)
  factory FormData.fromJson(Map<String, dynamic> json) {
    return FormData(
      dropDownOptions: json['dropDownOptions'] != null
          ? List<String>.from(jsonDecode(json['dropDownOptions']))
          : [],
    );
  }

  /// to json (encode list as string)
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['dropDownOptions'] = jsonEncode(dropDownOptions);
    return data;
  }
}



class Layout {
  String? displayType;
  String? visibility;
  LayoutProperties? properties;

  Layout({this.displayType, this.visibility, this.properties});

  factory Layout.fromJson(Map<String, dynamic> json) {
    return Layout(
      displayType: json['displayType'],
      visibility: json['visibility'],
      properties: json['properties'] != null ? LayoutProperties.fromJson(json['properties']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'displayType': displayType,
      'visibility': visibility,
      'properties': properties?.toJson(),
    };
  }
}

class LayoutProperties {
  FlexModel? flex;
  GridModel? grid;
  FlexChild? flexChild;

  LayoutProperties({this.flex,this.grid, this.flexChild});

  factory LayoutProperties.fromJson(Map<String, dynamic> json) {
    return LayoutProperties(
      flex: json['flex'] != null ? FlexModel.fromJson(json['flex']) : null,
      grid: json['grid'] != null ? GridModel.fromJson(json['grid']) : null,
      flexChild: json['flexChild'] != null ? FlexChild.fromJson(json['flexChild']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flex': flex?.toJson(),
      'flexChild': flexChild?.toJson(),
      'grid': grid?.toJson(),
    };
  }
}

class GalleryModel {
  String? column;
  HeightModel? vSpace;
  HeightModel? hSpace;
  PopUp? customPopUp;


  GalleryModel({
    this.column,
    this.vSpace,
    this.hSpace,
    this.customPopUp
  });

  factory GalleryModel.fromJson(Map<String, dynamic> json) {
    return GalleryModel(
      column: json['column'],
      vSpace: json['vSpace'] != null ? HeightModel.fromJson(json['vSpace']) : null,
      hSpace: json['hSpace'] != null ? HeightModel.fromJson(json['hSpace']) : null,
      customPopUp: json['customPopUp'] != null ? PopUp.fromJson(json['customPopUp']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'column': column,
      'vSpace': vSpace,
      'hSpace': hSpace,
      'customPopUp': customPopUp?.toJson(),

    };
  }
}

class FlexModel {
  String? flexDirection;
  String? flexWrap;
  String? justifyContent;
  String? alignItems;
  String? alignContent;
  HeightModel? vSpace;
  HeightModel? hSpace;
  String? flexWrapTitle;

  FlexModel({
    this.flexDirection,
    this.flexWrap,
    this.justifyContent,
    this.alignItems,
    this.alignContent,
    this.vSpace,
    this.hSpace,
    this.flexWrapTitle,
  });

  factory FlexModel.fromJson(Map<String, dynamic> json) {
    return FlexModel(
      flexDirection: json['flexDirection'],
      flexWrap: json['flexWrap'],
      justifyContent: json['justifyContent'],
      alignItems: json['alignItems'],
      alignContent: json['alignContent'],
      vSpace: json['vSpace'] != null ? HeightModel.fromJson(json['vSpace']) : null,
      hSpace: json['hSpace'] != null ? HeightModel.fromJson(json['hSpace']) : null,
      flexWrapTitle: json['flexWrapTitle'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flexDirection': flexDirection,
      'flexWrap': flexWrap,
      'justifyContent': justifyContent,
      'alignItems': alignItems,
      'alignContent': alignContent,
      'vSpace': vSpace,
      'hSpace': hSpace,
      'flexWrapTitle': flexWrapTitle,
    };
  }
}
class GridModel {
  String? rowCount;
  String? columnCount;
  String? gridDirection;
  String? alignItems;
  String? justifyContent;
  HeightModel? vSpace;
  HeightModel? hSpace;
  String? gridColumnAlignment;
  String? gridRowAlignment;

  GridModel({
    this.rowCount,
    this.columnCount,
    this.gridDirection,
    this.alignItems,
    this.justifyContent,
    this.vSpace,
    this.hSpace,
    this.gridColumnAlignment,
    this.gridRowAlignment
  });

  factory GridModel.fromJson(Map<String, dynamic> json) {
    return GridModel(
      rowCount: json['rowCount'],
      columnCount: json['columnCount'],
      gridDirection: json['gridDirection'],
      justifyContent: json['justifyContent'],
      alignItems: json['alignItems'],
      vSpace: json['vSpace'] != null ? HeightModel.fromJson(json['vSpace']) : null,
      hSpace: json['hSpace'] != null ? HeightModel.fromJson(json['hSpace']) : null,
      gridColumnAlignment: json['gridColumnAlignment'],
      gridRowAlignment: json['gridRowAlignment'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rowCount': rowCount,
      'columnCount': columnCount,
      'gridDirection': gridDirection,
      'justifyContent': justifyContent,
      'alignItems': alignItems,
      'vSpace': vSpace,
      'hSpace': hSpace,
      'gridColumnAlignment': gridColumnAlignment,
      'gridRowAlignment': gridRowAlignment,
    };
  }
}

class FlexChild {
  String? flexSizingType;
  String? flexGrow;
  String? flexShrink;
  HeightModel? flexBasis;
  String? childAlign;
  String? order;


  FlexChild({this.flexSizingType,this.flexGrow, this.flexShrink, this.flexBasis, this.childAlign,this.order});

  factory FlexChild.fromJson(Map<String, dynamic> json) {
    return FlexChild(
      flexSizingType: json['flexSizingType'],
      flexGrow: json['flexGrow'],
      flexShrink: json['flexShrink'],
      flexBasis: json['flexBasis'] != null ? HeightModel.fromJson(json['flexBasis']) : null,
      childAlign: json['childAlign'],
      order: json['order'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flexSizingType': flexSizingType,
      'flexGrow': flexGrow,
      'flexShrink': flexShrink,
      'flexBasis': flexBasis?.toJson(),
      'childAlign': childAlign,
      'order': order,
    };
  }
}


class PopUp {
  String? backDropEffect;
  String? bgColor;
  String? blurEffect;
  String? carousel;
  String? slideInterval;
  String? slideSpeed;
  String? isVisibleLeftRightIcon;



  PopUp({this.backDropEffect,this.bgColor, this.blurEffect, this.carousel, this.slideInterval,this.slideSpeed,this.isVisibleLeftRightIcon});

  factory PopUp.fromJson(Map<String, dynamic> json) {
    return PopUp(
      backDropEffect: json['backDropEffect'],
      bgColor: json['bgColor'],
      blurEffect: json['blurEffect'],
      carousel: json['carousel'],
      slideInterval: json['slideInterval'],
      slideSpeed: json['slideSpeed'],
      isVisibleLeftRightIcon: json['isVisibleLeftRightIcon'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'backDropEffect': backDropEffect,
      'bgColor': bgColor,
      'blurEffect': blurEffect,
      'carousel': carousel,
      'slideInterval': slideInterval,
      'slideSpeed': slideSpeed,
      'isVisibleLeftRightIcon': isVisibleLeftRightIcon,

    };
  }
}

class Dimension extends Equatable {
 final  HeightModel? width;
 final HeightModel? height;
 final HeightModel? minHeight;
 final HeightModel? maxHeight;
 final HeightModel? minWidth;
 final HeightModel? maxWidth;
 final OverflowModel? overflow;

  Dimension({this.width, this.height, this.minHeight, this.minWidth, this.maxHeight, this.maxWidth,this.overflow});

  @override
  List<Object?> get props => [width, height, minHeight, maxHeight, minWidth, maxWidth,overflow];

  factory Dimension.fromJson(Map<String, dynamic> json) {
    return Dimension(
      width: json['width'] != null ? HeightModel.fromJson(json['width']) : null,
      height: json['height'] != null ? HeightModel.fromJson(json['height']) : null,
      minHeight: json['minHeight'] != null ? HeightModel.fromJson(json['minHeight']) : null,
      maxHeight: json['maxHeight'] != null ? HeightModel.fromJson(json['maxHeight']) : null,
      minWidth: json['minWidth'] != null ? HeightModel.fromJson(json['minWidth']) : null,
      maxWidth: json['maxWidth'] != null ? HeightModel.fromJson(json['maxWidth']) : null,
      overflow: json["overflow"] == null ? null : OverflowModel.fromJson(json["overflow"]),

    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (width != null) {
      data['width'] = width!.toJson();
    }
    if (height != null) {
      data['height'] = height!.toJson();
    }
    if (minHeight != null) {
      data['minHeight'] = minHeight!.toJson();
    }
    if (minWidth != null) {
      data['minWidth'] = minWidth!.toJson();
    }
    if (maxHeight != null) {
      data['maxHeight'] = maxHeight!.toJson();
    }
    if (maxWidth != null) {
      data['maxWidth'] = maxWidth!.toJson();
    }
    data["overflow"] = overflow?.toJson();
    return data;
  }
}
class OverflowModel {
  String? overflowType;
  ScrollModel? scroll;

  OverflowModel({
    this.overflowType,
    this.scroll,
  });

  factory OverflowModel.fromJson(Map<String, dynamic> json) => OverflowModel(
    overflowType: json["overflowType"],
    scroll: json["scroll"] == null ? null : ScrollModel.fromJson(json["scroll"]),
  );

  Map<String, dynamic> toJson() => {
    "overflowType": overflowType,
    "scroll": scroll?.toJson(),
  };
}

class ScrollModel {
  String? scrollType;

  ScrollModel({
    this.scrollType,
  });

  factory ScrollModel.fromJson(Map<String, dynamic> json) => ScrollModel(
    scrollType: json["scrollType"],
  );

  Map<String, dynamic> toJson() => {
    "scrollType": scrollType,
  };
}

class Spacing {
  PaddingModel? padding;
  PaddingModel? margin;

  Spacing({this.padding, this.margin});

  Spacing.fromJson(Map<String, dynamic> json) {
    padding = json['padding'] != null ? PaddingModel.fromJson(json['padding']) : null;
    margin = json['margin'] != null ? PaddingModel.fromJson(json['margin']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (padding != null) {
      data['padding'] = padding!.toJson();
    }
    if (margin != null) {
      data['margin'] = margin!.toJson();
    }
    return data;
  }
}

class PositionModel {
  String? positionType;
  String? positionAlignment;
  PaddingModel? positionValue;

  PositionModel({
    this.positionType,
    this.positionAlignment,
    this.positionValue,
  });

  factory PositionModel.fromJson(Map<String, dynamic> json) => PositionModel(
    positionType: json["positionType"],
    positionAlignment: json["positionAlignment"],
    positionValue: json["positionValue"] == null ? null : PaddingModel.fromJson(json["positionValue"]),
  );

  Map<String, dynamic> toJson() => {
    "positionType": positionType,
    "positionAlignment": positionAlignment,
    "positionValue": positionValue?.toJson(),
  };
}

class PaddingModel {
  HeightModel? top;
  HeightModel? right;
  HeightModel? bottom;
  HeightModel? left;

  PaddingModel({this.top, this.right, this.bottom, this.left});

  PaddingModel.fromJson(Map<String, dynamic> json) {
    top = json['top'] != null ? HeightModel.fromJson(json['top']) : null;
    right = json['right'] != null ? HeightModel.fromJson(json['right']) : null;
    bottom = json['bottom'] != null ? HeightModel.fromJson(json['bottom']) : null;
    left = json['left'] != null ? HeightModel.fromJson(json['left']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (top != null) {
      data['top'] = top!.toJson();
    }
    if (right != null) {
      data['right'] = right!.toJson();
    }
    if (bottom != null) {
      data['bottom'] = bottom!.toJson();
    }
    if (left != null) {
      data['left'] = left!.toJson();
    }
    return data;
  }
}

class HeightModel extends Equatable {
  @override
  List<Object?> get props => [v, u, c];
 final String? v;
 final String? u;
 final String? c;

  const HeightModel({this.v, this.u, this.c});

  

  factory HeightModel.fromJson(Map<String, dynamic> json) {
    return HeightModel(
      v: json['v'] as String?,
      u: json['u'] as String?,
      c: json['c'] as String?,
    );
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['v'] = v;
    data['u'] = u;
    data['c'] = c;
    return data;
  }
}

class Background {
  String? backgroundType;
  dynamic opacity;
  Solid? solid;
  LinearModel? linearGradient;
  RadialModel? radialGradient;
  MediaModel? media;

  Background({
    this.backgroundType,
    this.opacity,
    this.solid,
    this.linearGradient,
    this.radialGradient,
    this.media,
  });

  factory Background.fromJson(Map<String, dynamic> json) => Background(
    backgroundType: json["backgroundType"],
    opacity: json["opacity"],
    solid: json["solid"] == null ? null : Solid.fromJson(json["solid"]),
    linearGradient: json["linearGradient"] == null ? null : LinearModel.fromJson(json["linearGradient"]),
    radialGradient: json["radialGradient"] == null ? null : RadialModel.fromJson(json["radialGradient"]),
    media: json["media"] == null ? null : MediaModel.fromJson(json["media"]),
  );

  Map<String, dynamic> toJson() => {
    "backgroundType": backgroundType,
    "opacity": opacity,
    "solid": solid?.toJson(),
    "linearGradient": linearGradient?.toJson(),
    "radialGradient": radialGradient?.toJson(),
    "media": media?.toJson(),
  };
}

class Solid {
  String? color;

  Solid({
    this.color,
  });

  factory Solid.fromJson(Map<String, dynamic> json) => Solid(
    color: json["color"],
  );

  Map<String, dynamic> toJson() => {
    "color": color,
  };
}

class LinearModel {
  String? angle;
  List<GradientColor>? colors;

  LinearModel({
    this.angle,
    this.colors,
  });

  factory LinearModel.fromJson(Map<String, dynamic> json) => LinearModel(
    angle: json["angle"],
    colors: json["colors"] == null ? [] : List<GradientColor>.from(json["colors"]!.map((x) => GradientColor.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "angle": angle,
    "colors": colors == null ? [] : List<dynamic>.from(colors!.map((x) => x.toJson())),
  };
}

class RadialModel {
  String? shape;
  HeightModel? size;
  RadialPositionModel? position;
  List<GradientColor>? colors;

  RadialModel({
    this.shape,
    this.size,
    this.position,
    this.colors,
  });

  factory RadialModel.fromJson(Map<String, dynamic> json) => RadialModel(
    shape: json["shape"],
    size: json["size"] == null ? null : HeightModel.fromJson(json["size"]),
    position: json["position"] == null ? null : RadialPositionModel.fromJson(json["position"]),
    colors: json["colors"] == null ? [] : List<GradientColor>.from(json["colors"]!.map((x) => GradientColor.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "shape": shape,
    "size": size?.toJson(),
    "position": position?.toJson(),
    "colors": colors == null ? [] : List<dynamic>.from(colors!.map((x) => x.toJson())),
  };
}

class RadialPositionModel {
  HeightModel? x;
  HeightModel? y;

  RadialPositionModel({this.x, this.y});

  factory RadialPositionModel.fromJson(Map<String, dynamic> json) {
    return RadialPositionModel(
      x: json['x'] != null ? HeightModel.fromJson(json['x'] as Map<String, dynamic>) : null,
      y: json['y'] != null ? HeightModel.fromJson(json['y'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'x': x?.toJson(),
      'y': y?.toJson(),
    };
  }
}

class GradientColor {
  String? color;
  String? stop;

  GradientColor({this.color, this.stop});

  factory GradientColor.fromJson(Map<String, dynamic> json) {
    return GradientColor(
      color: json['color'] as String?,
      stop: json['stop'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'color': color,
      'stop': stop,
    };
  }
}

class MediaModel {
  String? url;
  String? repeat;
  String? size;
  String? seoAlt;
  String? seoTitle;
  String ?videoUrl;

  MediaModel({
    this.url,
    this.repeat,
    this.size,
    this.seoAlt,
    this.seoTitle,
    this.videoUrl
  });

  factory MediaModel.fromJson(Map<String, dynamic> json) {
    return MediaModel(
      url: json['url'] as String?,
      repeat: json['repeat'] as String?,
      size: json['size'] as String?,
      seoAlt: json['seoAlt'] as String?,
      seoTitle: json['seoTitle'] as String?,
      videoUrl: json['videoUrl'] as String?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'repeat': repeat,
      'size': size,
      'seoAlt': seoAlt,
      'seoTitle': seoTitle,
      'videoUrl': videoUrl
    };
  }
}


class BoxDecorationModel {
  BorderModel? border;
  BoxShadowModel? boxShadow;

  BoxDecorationModel({
    this.border,
    this.boxShadow,
  });

  factory BoxDecorationModel.fromJson(Map<String, dynamic> json) => BoxDecorationModel(
    border: json["border"] == null ? null : BorderModel.fromJson(json["border"]),
    boxShadow: json["boxShadow"] == null ? null : BoxShadowModel.fromJson(json["boxShadow"]),
  );

  Map<String, dynamic> toJson() => {
    "border": border?.toJson(),
    "boxShadow": boxShadow?.toJson(),
  };
}

class WdgSpecialStyleModel {
  MarqueeModel? marquee;
  TabBarModel ? tabBar;
  IconModel ? icon;
  GoogleMapModel? googleMap;
  // TableWrapper? tableWrapper;
  TableModel? table;
  ProgressBarModel? progressBar;
  SliderModel? slider;
  GalleryModel? gallery;
  FormData? formData;


  WdgSpecialStyleModel({
    this.marquee,
    this.tabBar,
    // this.tableWrapper,
    this.table,
    this.icon,
    this.googleMap,
    this.progressBar,
    this.gallery,
    this.formData,
    this.slider
  });

  factory WdgSpecialStyleModel.fromJson(Map<String, dynamic> json) => WdgSpecialStyleModel(
    marquee: json["marquee"] == null ? null : MarqueeModel.fromJson(json["marquee"]),
    tabBar: json["tabBar"] == null ? null : TabBarModel.fromJson(json["tabBar"]),
    icon: json["icon"] == null ? null : IconModel.fromJson(json["icon"]),
    googleMap: json["googleMap"] == null ? null : GoogleMapModel.fromJson(json["googleMap"]),
    // tableWrapper: json['tableWrapper'] == null ? null : TableWrapper.fromJson(json['tableWrapper']),
    table: json['table'] == null ? null : TableModel.fromJson(json['table']),
    progressBar: json['progressBar'] == null ? null : ProgressBarModel.fromJson(json['progressBar']),
    slider: json['slider'] == null ? null : SliderModel.fromJson(json['slider']),
    gallery: json['gallery'] != null ? GalleryModel.fromJson(json['gallery']) : null,
    formData: json['formData'] == null ? null : FormData.fromJson(json['formData']),

  );

  Map<String, dynamic> toJson() => {
    "marquee": marquee?.toJson(),
    "tabBar": tabBar?.toJson(),
    "icon": icon?.toJson(),
    "googleMap": googleMap?.toJson(),
    // "tableWrapper": tableWrapper?.toJson(),
    "table": table?.toJson(),
    "progressBar": progressBar?.toJson(),
    "slider": slider?.toJson(),
    "gallery": gallery?.toJson(),
    "formData": formData?.toJson(),

};
}

class BorderModel {
  BorderStyleModel? borderStyle;
  BorderWidth? borderWidth;
  BorderColorModel? borderColor;
  BorderRadiusModel? borderRadius;

  BorderModel({
    this.borderStyle,
    this.borderWidth,
    this.borderColor,
    this.borderRadius,
  });

  factory BorderModel.fromJson(Map<String, dynamic> json) => BorderModel(
    borderStyle: json["borderStyle"] == null ? null : BorderStyleModel.fromJson(json["borderStyle"]),
    borderWidth: json["borderWidth"] == null ? null : BorderWidth.fromJson(json["borderWidth"]),
    borderColor: json["borderColor"] == null ? null : BorderColorModel.fromJson(json["borderColor"]),
    borderRadius: json["borderRadius"] == null ? null : BorderRadiusModel.fromJson(json["borderRadius"]),
  );

  Map<String, dynamic> toJson() => {
    "borderStyle": borderStyle?.toJson(),
    "borderWidth": borderWidth?.toJson(),
    "borderColor": borderColor?.toJson(),
    "borderRadius": borderRadius?.toJson(),
  };
}

class BorderColorModel {
  String? top;
  String? bottom;
  String? left;
  String? right;

  BorderColorModel({
    this.top,
    this.bottom,
    this.left,
    this.right,
  });

  factory BorderColorModel.fromJson(Map<String, dynamic> json) => BorderColorModel(
    top: json["top"],
    bottom: json["bottom"],
    left: json["left"],
    right: json["right"],
  );

  Map<String, dynamic> toJson() => {
    "top": top,
    "bottom": bottom,
    "left": left,
    "right": right,
  };
}

class BorderStyleModel {
  String? top;
  String? bottom;
  String? left;
  String? right;

  BorderStyleModel({
    this.top,
    this.bottom,
    this.left,
    this.right,
  });

  factory BorderStyleModel.fromJson(Map<String, dynamic> json) => BorderStyleModel(
    top: json["top"],
    bottom: json["bottom"],
    left: json["left"],
    right: json["right"],
  );

  Map<String, dynamic> toJson() => {
    "top": top,
    "bottom": bottom,
    "left": left,
    "right": right,
  };
}

class BorderWidth {
  HeightModel? top;
  HeightModel? right;
  HeightModel? bottom;
  HeightModel? left;

  BorderWidth({
    this.top,
    this.right,
    this.bottom,
    this.left,
  });

  factory BorderWidth.fromJson(Map<String, dynamic> json) => BorderWidth(
    top: json["top"] == null ? null : HeightModel.fromJson(json["top"]),
    right: json["right"] == null ? null : HeightModel.fromJson(json["right"]),
    bottom: json["bottom"] == null ? null : HeightModel.fromJson(json["bottom"]),
    left: json["left"] == null ? null : HeightModel.fromJson(json["left"]),
  );

  Map<String, dynamic> toJson() => {
    "top": top?.toJson(),
    "right": right?.toJson(),
    "bottom": bottom?.toJson(),
    "left": left?.toJson(),
  };
}

class BoxShadowModel {
  String? color;
  HeightModel? offsetX;
  HeightModel? offsetY;
  HeightModel? blurRadius;
  HeightModel? spreadRadius;

  BoxShadowModel({
    this.color,
    this.offsetX,
    this.offsetY,
    this.blurRadius,
    this.spreadRadius,
  });

  factory BoxShadowModel.fromJson(Map<String, dynamic> json) => BoxShadowModel(
    color: json["color"],
    offsetX: json["offsetX"] == null ? null : HeightModel.fromJson(json["offsetX"]),
    offsetY: json["offsetY"] == null ? null : HeightModel.fromJson(json["offsetY"]),
    blurRadius: json["blurRadius"] == null ? null : HeightModel.fromJson(json["blurRadius"]),
    spreadRadius: json["spreadRadius"] == null ? null : HeightModel.fromJson(json["spreadRadius"]),
  );

  Map<String, dynamic> toJson() => {
    "color": color,
    "offsetX": offsetX?.toJson(),
    "offsetY": offsetY?.toJson(),
    "blurRadius": blurRadius?.toJson(),
    "spreadRadius": spreadRadius?.toJson(),
  };
}

class BorderRadiusModel {
  HeightModel? topLeft;
  HeightModel? topRight;
  HeightModel? bottomLeft;
  HeightModel? bottomRight;

  BorderRadiusModel({
    this.topLeft,
    this.topRight,
    this.bottomLeft,
    this.bottomRight,
  });

  factory BorderRadiusModel.fromJson(Map<String, dynamic> json) => BorderRadiusModel(
    topLeft: json["topLeft"] == null ? null : HeightModel.fromJson(json["topLeft"]),
    topRight: json["topRight"] == null ? null : HeightModel.fromJson(json["topRight"]),
    bottomLeft: json["bottomLeft"] == null ? null : HeightModel.fromJson(json["bottomLeft"]),
    bottomRight: json["bottomRight"] == null ? null : HeightModel.fromJson(json["bottomRight"]),
  );

  Map<String, dynamic> toJson() => {
    "topLeft": topLeft?.toJson(),
    "topRight": topRight?.toJson(),
    "bottomLeft": bottomLeft?.toJson(),
    "bottomRight": bottomRight?.toJson(),
  };
}

class Typography {
  PlaceHolder? text;
  PlaceHolder? placeHolder;

  Typography({
    this.text,
    this.placeHolder,
  });

  factory Typography.fromJson(Map<String, dynamic> json) => Typography(
    text: json["text"] == null ? null : PlaceHolder.fromJson(json["text"]),
    placeHolder: json["placeHolder"] == null ? null : PlaceHolder.fromJson(json["placeHolder"]),
  );

  Map<String, dynamic> toJson() => {
    "text": text?.toJson(),
    "placeHolder": placeHolder?.toJson(),
  };
}

class PlaceHolder {
  String? value;
  String? fontFamily;
  HeightModel? fontSize;
  String? fontWeight;
  String? textColor;
  HeightModel? lineHeight;
  HeightModel? letterSpacing;
  HeightModel? wordSpacing;
  String? textAlign;
  TextDecorationModel? textDecoration;
  More? more;
  Background? foreground;

  PlaceHolder({
    this.value,
    this.fontFamily,
    this.fontSize,
    this.fontWeight,
    this.textColor,
    this.lineHeight,
    this.letterSpacing,
    this.wordSpacing,
    this.textAlign,
    this.textDecoration,
    this.more,
    this.foreground,
  });

  factory PlaceHolder.fromJson(Map<String, dynamic> json) => PlaceHolder(
    value: json["value"],
    fontFamily: json["fontFamily"],
    fontSize: json["fontSize"] == null ? null : HeightModel.fromJson(json["fontSize"]),
    fontWeight: json["fontWeight"],
    textColor: json["textColor"],
    lineHeight: json["lineHeight"] == null ? null : HeightModel.fromJson(json["lineHeight"]),
    letterSpacing: json["letterSpacing"] == null ? null : HeightModel.fromJson(json["letterSpacing"]),
    wordSpacing: json["wordSpacing"] == null ? null : HeightModel.fromJson(json["wordSpacing"]),
    textAlign: json["textAlign"],
    textDecoration: json["textDecoration"] == null ? null : TextDecorationModel.fromJson(json["textDecoration"]),
    more: json["more"] == null ? null : More.fromJson(json["more"]),
    foreground: json["foreground"] == null ? null : Background.fromJson(json["foreground"]),
  );

  Map<String, dynamic> toJson() => {
    "value": value,
    "fontFamily": fontFamily,
    "fontSize": fontSize?.toJson(),
    "fontWeight": fontWeight,
    "textColor": textColor,
    "lineHeight": lineHeight?.toJson(),
    "letterSpacing": letterSpacing?.toJson(),
    "wordSpacing": wordSpacing?.toJson(),
    "textAlign": textAlign,
    "textDecoration": textDecoration?.toJson(),
    "more": more?.toJson(),
    "foreground": foreground?.toJson(),
  };
}

class TextDecorationModel {
  List<String>? line;
  String? style;
  String? color;
  HeightModel? thick;
  HeightModel? offset;
  String? position;
  String? strokeColor;
  HeightModel? strokeWidth;

  TextDecorationModel({
    this.line,
    this.style,
    this.color,
    this.thick,
    this.offset,
    this.position,
    this.strokeColor,
    this.strokeWidth,
  });

  factory TextDecorationModel.fromJson(Map<String, dynamic> json) => TextDecorationModel(
    line: json["line"] != null ? List<String>.from(json["line"]) : null,
    style: json["style"],
    color: json["color"],
    thick: json["thick"] == null ? null : HeightModel.fromJson(json["thick"]),
    offset: json["offset"] == null ? null : HeightModel.fromJson(json["offset"]),
    position: json["position"],
    strokeColor: json["strokeColor"],
    strokeWidth: json["strokeWidth"] == null ? null : HeightModel.fromJson(json["strokeWidth"]),
  );

  Map<String, dynamic> toJson() => {
    "line": line,
    "style": style,
    "color": color,
    "thick": thick,
    "offset": offset?.toJson(),
    "position": position,
    "strokeColor": strokeColor,
    "strokeWidth": strokeWidth,
  };
}

class More {
  String? fontStyle;
  String? fontVariant;
  String? direction;
  String? whiteSpace;
  String? wordBreak;
  String? lineBreak;
  String? textTransform;
  BoxShadowModel? textShadow;
  String? textOverflow;

  More({
    this.fontStyle,
    this.fontVariant,
    this.direction,
    this.whiteSpace,
    this.wordBreak,
    this.lineBreak,
    this.textTransform,
    this.textShadow,
    this.textOverflow,
  });

  factory More.fromJson(Map<String, dynamic> json) => More(
    fontStyle: json["fontStyle"],
    fontVariant: json["fontVariant"],
    direction: json["direction"],
    whiteSpace: json["whiteSpace"],
    wordBreak: json["wordBreak"],
    lineBreak: json["lineBreak"],
    textTransform: json["textTransform"],
    textShadow: json["textShadow"] == null ? null : BoxShadowModel.fromJson(json["textShadow"]),
    textOverflow: json["textOverflow"],
  );

  Map<String, dynamic> toJson() => {
    "fontStyle": fontStyle,
    "fontVariant": fontVariant,
    "direction": direction,
    "whiteSpace": whiteSpace,
    "wordBreak": wordBreak,
    "lineBreak": lineBreak,
    "textTransform": textTransform,
    "textShadow": textShadow?.toJson(),
    "textOverflow": textOverflow,
  };
}

class AnimationModel {
  String? animationType;
  String? duration;
  String? delay;
  String? iterationCount;
  String? direction;
  String? fillMode;
  bool? isReversed;

  AnimationModel({
    this.animationType,
    this.duration,
    this.delay,
    this.iterationCount,
    this.direction,
    this.fillMode,
    this.isReversed,
  });

  factory AnimationModel.fromJson(Map<String, dynamic> json) => AnimationModel(
    animationType: json["animationType"],
    duration: json["duration"],
    delay: json["delay"],
    iterationCount: json["iterationCount"],
    direction: json["direction"],
    fillMode: json["fillMode"],
    isReversed: json["isReversed"],
  );

  Map<String, dynamic> toJson() => {
    "animationType": animationType,
    "duration": duration,
    "delay": delay,
    "iterationCount": iterationCount,
    "direction": direction,
    "fillMode": fillMode,
    "isReversed": isReversed,
  };
}

class Transition {
  String? transitionProperty;
  int? transitionDuration;
  String? transitionTimingFunction;
  int? transitionDelay;

  Transition({
    this.transitionProperty,
    this.transitionDuration,
    this.transitionTimingFunction,
    this.transitionDelay,
  });

  factory Transition.fromJson(Map<String, dynamic> json) => Transition(
    transitionProperty: json["transitionProperty"],
    transitionDuration: json["transitionDuration"],
    transitionTimingFunction: json["transitionTimingFunction"],
    transitionDelay: json["transitionDelay"],
  );

  Map<String, dynamic> toJson() => {
    "transitionProperty": transitionProperty,
    "transitionDuration": transitionDuration,
    "transitionTimingFunction": transitionTimingFunction,
    "transitionDelay": transitionDelay,
  };
}


class TransformModel {
  The2D? the2D;
  The3D? the3D;

  TransformModel({
    this.the2D,
    this.the3D,
  });

  factory TransformModel.fromJson(Map<String, dynamic> json) => TransformModel(
    the2D: json["2D"] == null ? null : The2D.fromJson(json["2D"]),
    the3D: json["3D"] == null ? null : The3D.fromJson(json["3D"]),
  );

  Map<String, dynamic> toJson() => {
    "2D": the2D?.toJson(),
    "3D": the3D?.toJson(),
  };
}

class The2D {
  The2DTransformOrigin? transformOrigin;
  The2DTransformValue? transformValue;

  The2D({
    this.transformOrigin,
    this.transformValue,
  });

  factory The2D.fromJson(Map<String, dynamic> json) => The2D(
    transformOrigin: json["transformOrigin"] == null ? null : The2DTransformOrigin.fromJson(json["transformOrigin"]),
    transformValue: json["transformValue"] == null ? null : The2DTransformValue.fromJson(json["transformValue"]),
  );

  Map<String, dynamic> toJson() => {
    "transformOrigin": transformOrigin?.toJson(),
    "transformValue": transformValue?.toJson(),
  };
}

class The2DTransformOrigin {
  HeightModel? x;
  HeightModel? y;

  The2DTransformOrigin({
    this.x,
    this.y,
  });

  factory The2DTransformOrigin.fromJson(Map<String, dynamic> json) => The2DTransformOrigin(
    x: json["x"] == null ? null : HeightModel.fromJson(json["x"]),
    y: json["y"] == null ? null : HeightModel.fromJson(json["y"]),
  );

  Map<String, dynamic> toJson() => {
    "x": x?.toJson(),
    "y": y?.toJson(),
  };
}


class The2DTransformValue {
  int? rotateX;
  int? rotateY;
  int? scaleX;
  int? scaleY;
  int? translateX;
  int? translateY;
  int? skewX;
  int? skewY;

  The2DTransformValue({
    this.rotateX,
    this.rotateY,
    this.scaleX,
    this.scaleY,
    this.translateX,
    this.translateY,
    this.skewX,
    this.skewY,
  });

  factory The2DTransformValue.fromJson(Map<String, dynamic> json) => The2DTransformValue(
    rotateX: json["rotateX"],
    rotateY: json["rotateY"],
    scaleX: json["scaleX"],
    scaleY: json["scaleY"],
    translateX: json["translateX"],
    translateY: json["translateY"],
    skewX: json["skewX"],
    skewY: json["skewY"],
  );

  Map<String, dynamic> toJson() => {
    "rotateX": rotateX,
    "rotateY": rotateY,
    "scaleX": scaleX,
    "scaleY": scaleY,
    "translateX": translateX,
    "translateY": translateY,
    "skewX": skewX,
    "skewY": skewY,
  };
}

class The3D {
  The3DTransformOrigin? transformOrigin;
  The3DTransformValue? transformValue;

  The3D({
    this.transformOrigin,
    this.transformValue,
  });

  factory The3D.fromJson(Map<String, dynamic> json) => The3D(
    transformOrigin: json["transformOrigin"] == null ? null : The3DTransformOrigin.fromJson(json["transformOrigin"]),
    transformValue: json["transformValue"] == null ? null : The3DTransformValue.fromJson(json["transformValue"]),
  );

  Map<String, dynamic> toJson() => {
    "transformOrigin": transformOrigin?.toJson(),
    "transformValue": transformValue?.toJson(),
  };
}

class The3DTransformOrigin {
  HeightModel? x;
  HeightModel? y;
  HeightModel? z;

  The3DTransformOrigin({
    this.x,
    this.y,
    this.z,
  });

  factory The3DTransformOrigin.fromJson(Map<String, dynamic> json) => The3DTransformOrigin(
    x: json["x"] == null ? null : HeightModel.fromJson(json["x"]),
    y: json["y"] == null ? null : HeightModel.fromJson(json["y"]),
    z: json["z"] == null ? null : HeightModel.fromJson(json["z"]),
  );

  Map<String, dynamic> toJson() => {
    "x": x?.toJson(),
    "y": y?.toJson(),
    "z": z?.toJson(),
  };
}

class The3DTransformValue {
  int? rotate3D;
  int? rotateX;
  int? rotateY;
  int? rotateZ;
  int? scale3D;
  int? scaleX;
  int? scaleY;
  int? scaleZ;
  int? translate3D;
  int? translateX;
  int? translateY;
  int? translateZ;

  The3DTransformValue({
    this.rotate3D,
    this.rotateX,
    this.rotateY,
    this.rotateZ,
    this.scale3D,
    this.scaleX,
    this.scaleY,
    this.scaleZ,
    this.translate3D,
    this.translateX,
    this.translateY,
    this.translateZ,
  });

  factory The3DTransformValue.fromJson(Map<String, dynamic> json) => The3DTransformValue(
    rotate3D: json["rotate3d"],
    rotateX: json["rotateX"],
    rotateY: json["rotateY"],
    rotateZ: json["rotateZ"],
    scale3D: json["scale3d"],
    scaleX: json["scaleX"],
    scaleY: json["scaleY"],
    scaleZ: json["scaleZ"],
    translate3D: json["translate3d"],
    translateX: json["translateX"],
    translateY: json["translateY"],
    translateZ: json["translateZ"],
  );

  Map<String, dynamic> toJson() => {
    "rotate3d": rotate3D,
    "rotateX": rotateX,
    "rotateY": rotateY,
    "rotateZ": rotateZ,
    "scale3d": scale3D,
    "scaleX": scaleX,
    "scaleY": scaleY,
    "scaleZ": scaleZ,
    "translate3d": translate3D,
    "translateX": translateX,
    "translateY": translateY,
    "translateZ": translateZ,
  };
}

class MarqueeModel {
  HeightModel? gap;
  String? frequency;

  MarqueeModel({
    this.gap,
    this.frequency,
  });

  factory MarqueeModel.fromJson(Map<String, dynamic> json) {
    return MarqueeModel(
      gap: json["gap"] == null ? null : HeightModel.fromJson(json["gap"]),
      frequency: json['repeat'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gap': gap,
      'frequency': frequency
    };
  }
}

class TabBarModel {
  HeightModel? tabHeaderSize;
  HeightModel? dividerSize;
  String? indicatorType;
  HeightModel? indicatorSize;
  String? tabDirection;
  String? dividerColor;
  String? indicatorColor;
  bool? isScrollable;
  bool? indicatorExpanded;

  TabBarModel({
    this.tabHeaderSize,
    this.dividerSize,
    this.indicatorType,
    this.indicatorSize,
    this.tabDirection,
    this.dividerColor,
    this.indicatorColor,
    this.isScrollable,
    this.indicatorExpanded
  });

  factory TabBarModel.fromJson(Map<String, dynamic> json) {
    return TabBarModel(
      tabHeaderSize: json["tabHeaderSize"] == null ? null : HeightModel.fromJson(json["tabHeaderSize"]),
      dividerSize: json["dividerSize"] == null ? null : HeightModel.fromJson(json["dividerSize"]),
      indicatorType: json['indicatorType'] as String?,
      indicatorSize: json["indicatorSize"] == null ? null : HeightModel.fromJson(json["indicatorSize"]),
      tabDirection: json['tabDirection'] as String?,
      dividerColor: json['dividerColor'] as String?,
      indicatorColor: json['indicatorColor'] as String?,
      isScrollable: json['isScrollable'] as bool?,
      indicatorExpanded: json['indicatorExpanded'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tabHeaderSize': tabHeaderSize,
      'dividerSize': dividerSize,
      'indicatorType': indicatorType,
      'indicatorSize': indicatorSize,
      'tabDirection': tabDirection,
      'dividerColor': dividerColor,
      'indicatorColor': indicatorColor,
      'isScrollable': isScrollable,
      'indicatorExpanded': indicatorExpanded,
    };
  }
}

class IconModel {

  String? iconUrl;
  String? secondaryIconUrl;
  String? referenceWidget;
  String? clickableWidget;
  String? alignment;
  String? positionedLeft;
  String? positionedRight;


  IconModel({
    this.iconUrl,
    this.secondaryIconUrl,
    this.referenceWidget,
    this.clickableWidget,
    this.alignment,
    this.positionedLeft,
    this.positionedRight
  });

  factory IconModel.fromJson(Map<String, dynamic> json) {
    return IconModel(
      iconUrl: json['iconUrl'] as String?,
      secondaryIconUrl: json['secondaryIconUrl'] as String?,
      clickableWidget: json['clickableWidget'] as String?,
      referenceWidget: json['referenceWidget'] as String?,
      alignment: json['alignment'] as String?,
      positionedLeft: json['positionedLeft'] as String?,
      positionedRight: json['positionedRight'] as String?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'iconUrl': iconUrl,
      'secondaryIconUrl': secondaryIconUrl,
      'clickableWidget': clickableWidget,
      'referenceWidget': referenceWidget,
      'alignment': alignment,
      'positionedLeft': positionedLeft,
      'positionedRight': positionedRight,

    };
  }
}

class GoogleMapModel{
  String ?mapKey;
  String ?mapStyle;
  String ?centerMarkers;

  String ?zoom;
  String? markers;
  bool ?enableFullScreen;
  bool ?movable;
  bool ?zoomControlsEnabled;
  bool ?markerFitBoundary;
  String ?pathType;
  String ?pathColor;
  String? stockWidth;
  String ?markerPath;

  GoogleMapModel({
    this.mapKey,
    this.mapStyle,
    this.centerMarkers,
    this.zoom,
    this.markers,
    this.enableFullScreen,
    this.movable,
    this.zoomControlsEnabled,
    this.markerFitBoundary,
    this.pathType,
    this.pathColor,
    this.stockWidth,
    this.markerPath
  });

  factory GoogleMapModel.fromJson(Map<String, dynamic> json) {
   
    return GoogleMapModel(
      mapKey: json['mapKey'] as String?,
      mapStyle: json['mapStyle'] as String?,
      centerMarkers: json['centerMarkers'] as String?,

      zoom: json['zoom'] as String?,
      markers: json['markers'] as String?,
      enableFullScreen: json['enableFullScreen'] as bool?,
      movable: json['movable'] as bool?,
      zoomControlsEnabled: json['zoomControlsEnabled'] as bool?,
      markerFitBoundary: json['markerFitBoundary'] as bool?,
      pathType: json['pathType'] as String?,
      pathColor: json['pathColor'] as String?,
      stockWidth: json['stockWidth'] as String?,
      markerPath: json['markerPath'] as String?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mapKey': mapKey,
      'mapStyle': mapStyle,
      'centerMarkers': centerMarkers,
      'markers': markers,
      'zoom': zoom,
      'enableFullScreen': enableFullScreen,
      'movable': movable,
      'zoomControlsEnabled': zoomControlsEnabled,
      'markerFitBoundary': markerFitBoundary,
      'pathType': pathType,
      'pathColor': pathColor,
      'stockWidth': stockWidth,
      'markerPath': markerPath
    };
  }

}


class ProgressBarModel{
  String ?shape;
  String ?thickness;
  String ?step;
  String ?direction;
  String ?tooltipColor;
  String ?tooltipBackgroundColor;
  String ? tooltipHandleColor;
  String? thicknessType;
  String ? thicknessPercentage;
  String? activeColor;
  String? inActiveColor;

  ProgressBarModel({
    this.shape,
    this.thickness,
    this.step,
    this.direction,
    this.tooltipColor,
    this.tooltipBackgroundColor,
    this.tooltipHandleColor,
    this.thicknessType,
    this.thicknessPercentage,
    this.activeColor,
    this.inActiveColor  
  });

  factory ProgressBarModel.fromJson(Map<String, dynamic> json) {
    return ProgressBarModel(
      shape: json['shape'] as String?,
      thickness: json['thickness'] as String?,
      step: json['step'] as String?,
      direction: json['direction'] as String?,
      tooltipColor: json['tooltipColor'] as String?,
      thicknessType:json['thicknessType'] as String?,
      tooltipBackgroundColor: json['tooltipBackgroundColor'] as String?,
      thicknessPercentage:json['thicknessPercentage'] as String?,
      tooltipHandleColor: json['tooltipHandleColor'] as String?,
      activeColor: json['activeColor'] as String?,
      inActiveColor: json['inActiveColor'] as String?
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shape': shape,
      'thickness': thickness,
      'step': step,
      'direction': direction,
      'tooltipColor': tooltipColor,
      'tooltipBackgroundColor': tooltipBackgroundColor,
      'tooltipHandleColor': tooltipHandleColor,
      'thicknessType':thicknessType,
      'thicknessPercentage':thicknessPercentage,
      'activeColor':activeColor,
      'inActiveColor':inActiveColor
    };
  }
}

class SliderModel{
  final String? sliderDirection;
  final String? sliderIndicatorType;
  final String? sliderArrowVisible;
  final String? arrowActiveColor;
  final String? arrowDeactivatedColor;
  final String? indicatorActiveColor;
  final String? indicatorDeactivatedColor;
  final String? indicatorPositionType;
  final String? sliderAutoPlay;
  final String? sliderAutoPlayDuration;
  /// Carousel
  final String? slideSpeed;
  final String? slideinterval;
  final String? isLeftRightIconVisible;
  final String? isCrossIconVisible;
  final String? carousel;

  SliderModel({this.sliderDirection, this.sliderIndicatorType, this.sliderArrowVisible, this.arrowActiveColor, this.arrowDeactivatedColor, this.indicatorActiveColor, this.indicatorDeactivatedColor, this.indicatorPositionType, this.sliderAutoPlay, this.sliderAutoPlayDuration, this.slideSpeed, this.slideinterval, this.isLeftRightIconVisible, this.isCrossIconVisible, this.carousel
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
        sliderDirection: json['sliderDirection'] as String?,
        sliderIndicatorType: json['sliderIndicatorType'] as String?,
        sliderArrowVisible: json['sliderArrowVisible'] as String?,
        arrowActiveColor: json['arrowActiveColor'] as String?,
        arrowDeactivatedColor: json['arrowDeactivatedColor'] as String?,
        indicatorActiveColor:json['indicatorActiveColor'] as String?,
        indicatorDeactivatedColor: json['indicatorDeactivatedColor'] as String?,
        indicatorPositionType:json['indicatorPositionType'] as String?,
        sliderAutoPlay: json['sliderAutoPlay'] as String?,
        sliderAutoPlayDuration: json['sliderAutoPlayDuration'] as String?,
        slideSpeed: json['slideSpeed'] as String?,
        slideinterval: json['slideinterval'] as String?,
        isLeftRightIconVisible: json['isLeftRightIconVisible'] as String?,
        isCrossIconVisible: json['isCrossIconVisible'] as String?,
      carousel: json['carousel'] as String?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      "sliderDirection": sliderDirection,
      "sliderIndicatorType": sliderIndicatorType,
      "sliderArrowVisible": sliderArrowVisible,
      "arrowActiveColor": arrowActiveColor,
      "arrowDeactivatedColor": arrowDeactivatedColor,
      "indicatorActiveColor": indicatorActiveColor,
      "indicatorDeactivatedColor": indicatorDeactivatedColor,
      "indicatorPositionType": indicatorPositionType,
      "sliderAutoPlay": sliderAutoPlay,
      "sliderAutoPlayDuration": sliderAutoPlayDuration,
      "slideSpeed": slideSpeed,
      "slideinterval": slideinterval,
      "isLeftRightIconVisible": isLeftRightIconVisible,
      "isCrossIconVisible": isCrossIconVisible,
      "carousel": carousel
    };
  }
}


  // "tableArrowColor": "#FF000000",
  // "headerText": "Write Label",
  // "tableCellColor": "#FFFFFFFF",
  // "tableHeaderColor": "#FFF2F2F2",
  // "tableColumn": "4",
  // "tableRow": "4",
  // "numberofrowspagination": "5",
  // "cellMinimumHeight": "90",
  // "headerHeight": "90",
  // "width": "1366",
  // "bgColor": "#FFFFFFFF",
  // "selected": true,
  // "isSelected": true,
  // "isHover": true,
  // "isDraggable": true,
  // "insertTop": true,
  // "borderRadius": "8px",
  // "isFixed": true,
  // "parallaxType": "Vertical",
  // "design": "TableWrapper"


// class TableWrapper{
//   String ? tableArrowColor;
//   String ? tableCellColor;
//   String ? tableHeaderColor;
//   String ? tableColumn;
//   String ? tableRow;
//   String ? numberofrowspagination;
//   String ? cellMinimumHeight;
//   String ? headerHeight;
//   bool ? insertTop;
//   String ? borderRadius;
//   bool ? isFixed;
//   String ? design;

//   TableWrapper({
//     this.tableArrowColor,
//     this.tableCellColor,
//     this.tableHeaderColor,
//     this.tableColumn,
//     this.tableRow,
//     this.numberofrowspagination,
//     this.cellMinimumHeight,
//     this.headerHeight,
//     this.insertTop,
//     this.borderRadius,
//     this.isFixed,
//     this.design
//   });

//   /// from json
  
//   factory TableWrapper.fromJson(Map<String, dynamic> json) {
//     return TableWrapper(
//       tableArrowColor: json['tableArrowColor'] as String?,
//       tableCellColor: json['tableCellColor'] as String?,
//       tableHeaderColor: json['tableHeaderColor'] as String?,
//       tableColumn: json['tableColumn'] as String?,
//       tableRow: json['tableRow'] as String?,
//       numberofrowspagination: json['numberofrowspagination'] as String?,
//       cellMinimumHeight: json['cellMinimumHeight'] as String?,
//       headerHeight: json['headerHeight'] as String?,
//       insertTop: json['insertTop'] as bool?,
//       borderRadius: json['borderRadius'] as String?,
//       isFixed: json['isFixed'] as bool?,
//       design: json['design'] as String?,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
 
//       'insertTop': insertTop,
//       'borderRadius': borderRadius,
//       'isFixed': isFixed,
//       'design': design
//     };
//   }
// }



class TableModel{
  String ?tableArrowColor;
  String ?tableCellColor;
  String ?tableHeaderColor;
  String ?tableColumn;
  String ?tableRow;
  String ?numberofrowspagination;
  String ?cellMinimumHeight;
  String ?headerHeight;
  TablePayLoadSettings ?tablePayLoadSettings;

  TableModel({
    this.tableArrowColor,
    this.tableCellColor,
    this.tableHeaderColor,
    this.tableColumn,
    this.tableRow,
    this.numberofrowspagination,
    this.cellMinimumHeight,
    this.headerHeight,
    this.tablePayLoadSettings
  });

  /// from json
  
  factory TableModel.fromJson(Map<String, dynamic> json) {
    return TableModel(
      tableArrowColor: json['tableArrowColor'] as String?,
      tableCellColor: json['tableCellColor'] as String?,
      tableHeaderColor: json['tableHeaderColor'] as String?,
      tableColumn: json['tableColumn'] as String?,
      tableRow: json['tableRow'] as String?,
      numberofrowspagination: json['numberofrowspagination'] as String?,
      cellMinimumHeight: json['cellMinimumHeight'] as String?,
      headerHeight: json['headerHeight'] as String?,

      // tablePayLoadSettings: TablePayLoadSettings.fromJson(json['table_payload_settings']),
    );
  }
  /// to json

  Map<String, dynamic> toJson() => {
    'tableArrowColor': tableArrowColor,
    'tableCellColor': tableCellColor,
    'tableHeaderColor': tableHeaderColor,
    'tableColumn': tableColumn,
    'tableRow': tableRow,
    'numberofrowspagination': numberofrowspagination,
    'cellMinimumHeight': cellMinimumHeight,
    'headerHeight': headerHeight,
    'table_payload_settings': tablePayLoadSettings?.toJson(),
  };

}


///new default attrs*/
