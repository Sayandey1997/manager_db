
import 'package:equatable/equatable.dart';

class SeoSettingsModel extends Equatable{
  final String? titleTag;
  final String? metaDescription;
  final String ?urlStructure;
  final String ?siteDescription;
  final String ?xmlSitemapUrl;
  final String ? robotsTxt;
  final String ? backlinks;
  final String ?socialSharing;
  final String ?googleAnalyticsID;
  final String ?googleMyBusiness;

  const SeoSettingsModel({
    this.titleTag,
    this.metaDescription,
    this.urlStructure,
    this.siteDescription,
    this.xmlSitemapUrl,
    this.robotsTxt,
    this.backlinks,
    this.socialSharing,
    this.googleAnalyticsID,
    this.googleMyBusiness,
  });

  @override
  List<Object?> get props => [
    titleTag,
    metaDescription,
    urlStructure,
    siteDescription,
    xmlSitemapUrl,
    robotsTxt,
    backlinks,
    socialSharing,
    googleAnalyticsID,
    googleMyBusiness,
  ];
  ///from json
  factory SeoSettingsModel.fromJson(Map<String, dynamic> json) {
    return SeoSettingsModel(
      titleTag: json['title_tag'],
      metaDescription: json['meta_description'],
      urlStructure: json['url_structure'],
      siteDescription: json['site_description'],
      xmlSitemapUrl: json['xml_sitemap_url'],
      robotsTxt: json['robots_txt'],
      backlinks: json['backlinks'],
      socialSharing: json['social_sharing'],
      googleAnalyticsID: json['google_analytics_id'],
      googleMyBusiness: json['google_my_business'],
    );
  }
  /// to json
  Map<String, dynamic> toJson() => {
    'title_tag': titleTag,
    'meta_description': metaDescription,
    'url_structure': urlStructure,
    'site_description': siteDescription,
    'xml_sitemap_url': xmlSitemapUrl,
    'robots_txt': robotsTxt,
    'backlinks': backlinks,
    'social_sharing': socialSharing,
    'google_analytics_id': googleAnalyticsID,
    'google_my_business': googleMyBusiness,
  };
}