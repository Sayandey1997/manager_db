class GetPageDataModel {
  GetPageDataModel({
    this.status,
    this.msg,
    this.pages,
  });

  final String? status;
  final String? msg;
  final List<Pages>? pages;

  factory GetPageDataModel.fromJson(Map<String, dynamic> json) {
    return GetPageDataModel(
      status: json["status"],
      msg: json["msg"],
      pages: json["pages"] == null ? [] : List<Pages>.from(json["pages"]!.map((x) => Pages.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
        "pages": pages!.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() => 'GetPageDataModel(status: $status, msg: $msg, pages: $pages)';
}

class Pages {
  Pages(
      {this.cmsPageId,
      this.productId,
      this.cmsPageName,
      this.cmsPageTitle,
      this.cmsPageType,
      this.cmsPageKeyword,
      this.cmsPageDescription,
      this.cmsPageSlug,
      this.cmsPageImageUrl,
      this.cmsPageStatus,
      this.pagesList,
      this.design,
      this.isExpanded = false});

  final String? cmsPageId;
  final String? productId;
  final String? cmsPageName;
  final String? cmsPageTitle;
  final String? cmsPageType;
  final String? cmsPageKeyword;
  final String? cmsPageDescription;
  final String? cmsPageSlug;
  final String? cmsPageImageUrl;
  final String? cmsPageStatus;
  List<Pages>? pagesList = [];
  String? design;
  bool isExpanded;

  factory Pages.fromJson(Map<String, dynamic> json) {
    return Pages(
      cmsPageId: json["cms_page_Id"],
      productId: json["product_Id"],
      cmsPageName: json["cms_page_Name"],
      cmsPageTitle: json["cms_page_Title"],
      cmsPageType: json["cms_page_Type"],
      cmsPageKeyword: json["cms_page_Keyword"],
      cmsPageDescription: json["cms_page_Description"],
      cmsPageSlug: json["cms_page_Slug"],
      cmsPageImageUrl: json["cms_page_Image_Url"],
      cmsPageStatus: json["cms_page_Status"],
      design: json["design"],
    );
  }

  Map<String, dynamic> toJson() => {
        "cms_page_Id": cmsPageId,
        "product_Id": productId,
        "cms_page_Name": cmsPageName,
        "cms_page_Title": cmsPageTitle,
        "cms_page_Type": cmsPageType,
        "cms_page_Keyword": cmsPageKeyword,
        "cms_page_Description": cmsPageDescription,
        "cms_page_Slug": cmsPageSlug,
        "cms_page_Image_Url": cmsPageImageUrl,
        "cms_page_Status": cmsPageStatus,
        "design": design
      };

  /*WidgetNode? getDesign({bool isDrawer = false}) {
    try {
      var sss= design?.replaceRange(0, 0, '');
      Map<String, dynamic> valueMap = json.decode(sss.toString());
      var ss=WidgetNode.fromJson(valueMap);
      if(isDrawer){
        return ss.children?.first;
      }
      var node=ss.children?.first.type=="QMainCanvas" ? ss.children?.first :ss;
      print("node?.type ${node?.type}");
      return node;//WidgetNode.fromJson(valueMap) ;
    } catch (e, stackTrace) {
      debugPrint("Error in Page design parse: $e");
      //debugPrint("Stack trace: $stackTrace");
    }
    return null;
  }*/



  @override
  String toString() {
    return 'Pages{cmsPageId: $cmsPageId, productId: $productId, cmsPageName: $cmsPageName, cmsPageTitle: $cmsPageTitle, cmsPageType: $cmsPageType, cmsPageKeyword: $cmsPageKeyword, cmsPageDescription: $cmsPageDescription, cmsPageSlug: $cmsPageSlug, cmsPageImageUrl: $cmsPageImageUrl, cmsPageStatus: $cmsPageStatus, pagesList: $pagesList, design: $design, isExpanded: $isExpanded}';
  }

  /// copy with 
  Pages copyWith({
      String? cmsPageId,
   String? productId,
   String? cmsPageName,
   String? cmsPageTitle,
   String? cmsPageType,
   String? cmsPageKeyword,
   String? cmsPageDescription,
   String? cmsPageSlug,
   String? cmsPageImageUrl,
   String? cmsPageStatus,
  List<Pages>? pagesList,
  String? design,
  bool? isExpanded,

  }){
    return Pages(
      cmsPageId: cmsPageId??this.cmsPageId,
      productId: productId??this.productId,
      cmsPageName: cmsPageName??this.cmsPageName,
      cmsPageTitle: cmsPageTitle??this.cmsPageTitle,
      cmsPageType: cmsPageType??this.cmsPageType,
      cmsPageKeyword: cmsPageKeyword??this.cmsPageKeyword,
      cmsPageDescription: cmsPageDescription??this.cmsPageDescription,
      cmsPageSlug: cmsPageSlug??this.cmsPageSlug,
      cmsPageImageUrl: cmsPageImageUrl??this.cmsPageImageUrl,
      cmsPageStatus: cmsPageStatus??this.cmsPageStatus,
      pagesList: pagesList??this.pagesList,
      design: design??this.design,
      isExpanded: isExpanded??this.isExpanded
    );
  }
  
}
