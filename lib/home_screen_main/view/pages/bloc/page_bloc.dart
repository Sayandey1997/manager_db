import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_event.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_state.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/get_pages_data.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/repository/page_repo.dart';


class PageBloc extends Bloc<PageEvent, PageState> {
  final PageRepo? _pageRepo;
 

  PageBloc(this._pageRepo) : super(PageState()) {
    on<FetchPageDataEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
       GetPageDataModel? pageDataModel = await _pageRepo?.getPages(event.pageId,projectId: event.projectID,pageType: event.type);
        if (pageDataModel!.status == "Success") {
         final pages = pageDataModel.pages!.where((x) => x.cmsPageType == "1").toList();
         final components = pageDataModel.pages!.where((x) => x.cmsPageType == "2").toList();
         final modal = pageDataModel.pages!.where((x) => x.cmsPageType == "3").toList();
         emit(state.copyWith(pages: pages, components: components, modal: modal, isLoading: false));

        
        } 
    });

    on<UpdatedPageEvent>((event, emit) {
      // emit(AddPageLoadedState(event.components));
      
    });
    /*on<AddPageEvent>((event, emit) async {
      //emit(PageInitialState());
      emit(state.copyWith(isLoading: true));
      
      try {
        var data = await _pageRepo?.addPage(event.pageName, event.pageSlug, event.pageType, event.pageId, event.type);
        AddComponentModel dataModel = AddComponentModel.fromJson(data!);
        if (dataModel.status == "Success") {
          var projectsItem = Pages(
              cmsPageId: dataModel.data!.cmsPageId,
              productId: dataModel.data!.productId,
              cmsPageName: dataModel.data!.cmsPageName,
              cmsPageTitle: dataModel.data!.cmsPageTitle,
              cmsPageType: dataModel.data!.cmsPageType,
              cmsPageKeyword: dataModel.data!.cmsPageKeyword,
              cmsPageDescription: dataModel.data!.cmsPageDescription,
              cmsPageSlug: dataModel.data!.cmsPageSlug,
              cmsPageStatus: dataModel.data!.cmsPageStatus,
              isExpanded: true);
          if (event.type == "Page") {
            // pages.insert(0, projectsItem);
            // emit(AddPageLoadedState(pages));
          List<Pages> pages = state.pages;
          pages.insert(0, projectsItem);
            emit(state.copyWith(pages:pages, isLoading: false));
          } else if (event.type == "Modal") {
            List<Pages> modal = state.modal;
            modal.insert(0, projectsItem);
            // emit(AddPageLoadedState(modal));
            emit(state.copyWith(modal: modal, isLoading: false));
          } else {
            List<Pages> components = state.components;
            components.insert(0, projectsItem);
            // emit(AddPageLoadedState([...components]));
            emit(state.copyWith(components:components, isLoading: false));
          }
        } else {
          
        }
      } catch (e) {
        emit(state.copyWith(isLoading: false));
        debugPrint(e.toString());
       
      }
    });
     on<DuplicatePageEvent>((event, emit) async {
      //emit(PageInitialState());
      

      try {
        var data = await _pageRepo?.dublicatetPage(event.pageName, event.pageSlug, event.pageData.cmsPageId.toString(),);
        AddComponentModel dataModel = AddComponentModel.fromJson(data!);
        // var projectsItem = Pages(cmsPageId: event.pageId, cmsPageName: event.pageName, cmsPageType: event.pageType, cmsPageSlug: event.pageSlug);

        if (dataModel.status == "Success") {
          

           if (event.type == "Page") {
            // pages.insert(0, event.pageData.copyWith(
            //   cmsPageName: event.pageName,
            //   cmsPageSlug: event.pageSlug,
            //   cmsPageId: dataModel.data!.cmsPageId,

            // ));

            // emit(AddPageLoa÷dedState(pages));
            emit(state.copyWith(pages: [...state.pages, event.pageData.copyWith(
              cmsPageName: event.pageName,
               cmsPageId: dataModel.data!.cmsPageId,
               cmsPageSlug: event.pageSlug,

            )]));
          } else if (event.type == "Modal") {
            // modal.insert(0, event.pageData.copyWith(
            //   cmsPageName: event.pageName,
            //    cmsPageId: dataModel.data!.cmsPageId,
            // ));
            // emit(AddPageLoadedState(modal));
            emit(state.copyWith(modal: [...state.modal, event.pageData.copyWith(
              cmsPageName: event.pageName,
               cmsPageId: dataModel.data!.cmsPageId,
            )]));
          } else {
            // components.insert(0, event.pageData.copyWith(
            //   cmsPageName: event.pageName,
            //    cmsPageId: dataModel.data!.cmsPageId,
            // ));
            // emit(AddPageLoadedState([...components]));
            emit(state.copyWith(components: [...state.components, event.pageData.copyWith(
              cmsPageName: event.pageName,
               cmsPageId: dataModel.data!.cmsPageId,
            )]));
          }
          
        }
      } catch (e) {
        // emit(PageErrorState("error: $e"));
      }
    });


    on<EditPageEvent>((event, emit) async {
      //emit(PageInitialState());


      emit(state.copyWith(isLoading: true));
      

      try {
        var data = await _pageRepo?.editPage(event.pageName, event.pageSlug, event.pageType, event.pageId, event.type);
        AddComponentModel dataModel = AddComponentModel.fromJson(data!);
        var projectsItem = Pages(cmsPageId: event.pageId, cmsPageName: event.pageName, cmsPageType: event.pageType, cmsPageSlug: event.pageSlug);

        if (dataModel.status == "Success") {
          List<int>? indices;
          if (event.type == "Page") {
            indices = findPageIndices(state.pages, event.pageId);

            List<Pages> pages = state.pages.toList();
           
            ///update value at index
            if (indices != null) {
              pages[indices[0]] = projectsItem;
              
              emit(state.copyWith(pages: pages));
            }
          } else if (event.type == "Modal") {
            List<Pages> modal = state.modal.toList();
            indices = findPageIndices(state.modal, event.pageId);
            if (indices != null) {
              
              modal[indices[0]] = projectsItem;
              emit(state.copyWith(modal: modal));
            }
          } else {
            List<Pages> components = state.components.toList();
            indices = findPageIndices(state.components, event.pageId);
            if (indices != null) {
              components[indices[0]] = projectsItem;
              emit(state.copyWith(components: components));
            }
          }
        } else {
         
        }
        emit(state.copyWith(isLoading: false));
      } catch (e) {
          emit(state.copyWith(isLoading: false));
      }
    });

    on<DeletePageEvent>((event, emit) async {
      //emit(PageInitialState());
    

      try {
        var data = await _pageRepo?.deletePage(event.itemId);
        if (data!["status"] == 'Success') {
          List<int>? indices;
          if (event.type == "Page") {
            emit(state.copyWith(pages: state.pages.where((e) => e.cmsPageId != event.itemId).toList()));
          } else if (event.type == "Modal") {
            indices = findPageIndices(state.modal, event.itemId);
            if (indices != null) {
              emit(state.copyWith(modal: state.modal.where((e) => e.cmsPageId != event.itemId).toList()));
            }
          } else {
           emit(state.copyWith(components: state.components.where((e) => e.cmsPageId != event.itemId).toList()));
          }
        } else {
          
        }
      } catch (e) {
       debugPrint("error: $e");
      }
    });

    on<FetchSubPageDataEvent>((event, emit) async {
      try {
        GetPageDataModel? pageDataModel = await _pageRepo?.getPages(event.pageId);
        if (pageDataModel!.status == "Success") {
          if (pageDataModel.pages!.isNotEmpty) {
            final pages = addPagesRecursively(state.pages, pageDataModel.pages, int.parse(event.pageId));
            emit(state.copyWith(pages: pages));
          }else{
            final pages = expandParentRecursively(state.pages, int.parse(event.pageId));
            emit(state.copyWith(pages: pages));
          }
        } else {
          
        }
      } catch (e) {
        debugPrint("error: $e");
      }
    });

    on<AddSubPageEvent>((event, emit) async {
      //emit(PageInitialState());
      

      try {
        var data = await _pageRepo?.addPage(event.pageName, event.pageSlug, event.pageType, event.pageId, event.type);
        AddComponentModel dataModel = AddComponentModel.fromJson(data!);
        if (dataModel.status == "Success") {
          var projectsItem = Pages(
              cmsPageId: dataModel.data!.cmsPageId,
              productId: dataModel.data!.productId,
              cmsPageName: dataModel.data!.cmsPageName,
              cmsPageTitle: dataModel.data!.cmsPageTitle,
              cmsPageType: dataModel.data!.cmsPageType,
              cmsPageKeyword: dataModel.data!.cmsPageKeyword,
              cmsPageDescription: dataModel.data!.cmsPageDescription,
              cmsPageSlug: dataModel.data!.cmsPageSlug,
              cmsPageStatus: dataModel.data!.cmsPageStatus,
              isExpanded: true);
          if (event.type == "Page") {
            if (event.page.pagesList != null) {
              event.page.pagesList!.insert(0, projectsItem);
            } else {
              event.page.pagesList = [];
              event.page.pagesList!.insert(0, projectsItem);
            }
            final pages = addNewPageRecursively(state.pages, projectsItem, int.parse(event.pageId));
            emit(state.copyWith(pages: pages));
          }
        } else {
          
        }
      } catch (e) {
        debugPrint("error: $e");
      }
    });*/
  }
}
