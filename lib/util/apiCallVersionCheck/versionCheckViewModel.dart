
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/util/apiCallVersionCheck/apiProvider.dart';
import 'package:sql_manager/util/apiCallVersionCheck/app_update_data_model.dart';

final versionCheckerProvider = ChangeNotifierProvider<VersionCheckerViewModel>((ref) {
  return VersionCheckerViewModel(ref: ref);
});
class VersionCheckerViewModel extends ChangeNotifier {
  Ref? ref;
  ApiProvider? repo;
  AppVersionDataModel? appVersionDataModel;
  VersionCheckerViewModel({this.ref}) {
    repo = ref!.read(apiServiceProvider);
  }

  Future<void> getPlatformVersion(formData) async {
    appVersionDataModel = await repo!.getPlatformVersion(formData);
    notifyListeners();
  }
}