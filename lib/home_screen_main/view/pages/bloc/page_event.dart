

import 'package:kuick_diagram/home_screen_main/view/pages/model/get_pages_data.dart';

abstract class PageEvent {}

class FetchPageDataEvent extends PageEvent {
  final String type;
  final String pageId;
  final String? projectID;

  FetchPageDataEvent(this.type, this.pageId,{this.projectID});
}

class FetchSubPageDataEvent extends PageEvent {
  final String type;
  final String pageId;

  FetchSubPageDataEvent(this.type, this.pageId);
}

class AddPageEvent extends PageEvent {
  final String pageName;
  final String pageType;
  final String pageId;
  final String pageSlug;
  final String type;

  AddPageEvent(this.pageName, this.type, this.pageType, this.pageSlug, this.pageId);
}
class UpdatedPageEvent extends PageEvent {
  final List<Pages> components;
  UpdatedPageEvent({required this.components});
}

class AddSubPageEvent extends PageEvent {
  final String pageName;
  final String pageType;
  final String pageId;
  final String pageSlug;
  final String type;
  final Pages page;

  AddSubPageEvent(this.pageName, this.type, this.pageType, this.pageSlug, this.pageId, this.page);
}



class EditPageEvent extends PageEvent {
  final int index;
  final String type;
  final String pageName;
  final String pageType;
  final String pageId;
  final String pageSlug;

  EditPageEvent(this.pageId, this.pageName, this.index, this.type, this.pageType, this.pageSlug);
}

class DeletePageEvent extends PageEvent {
  final String itemId;
  final int index;
  final String type;

  DeletePageEvent(this.itemId, this.index, this.type);
}

/// dublicate page
class DuplicatePageEvent extends PageEvent {
 
 
  final Pages pageData;
  final String type;
  final String pageName;
  final String pageSlug;

  DuplicatePageEvent({required this.pageData,required this.type,required this.pageName,required this.pageSlug});
}
