
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:veconnect/core/logger/logger.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'permissions_handler.g.dart';

@Riverpod(keepAlive: true)
class PermissionsHandler extends _$PermissionsHandler {
  Future<PermissionStatus?> isGrantedPhotosPermission() async {
    if(_isAndroid) {
      if (await checkVersionAndroid()) {
        return state[Permission.photos];
      } else {
        return state[Permission.storage];
      }
    }else {
      return state[Permission.photos];
    }

  }

  Future<bool> checkVersionAndroid() async {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    if (androidInfo.version.sdkInt <= 32) {
      return false;
    } else {
      return true;
    }
  }

  bool get _isIos => Platform.isIOS;

  bool get _isAndroid => Platform.isAndroid;

  @override
  Map<Permission, PermissionStatus> build() {
    return <Permission, PermissionStatus>{};
  }

  /// Deprecated permissions storage with compile SDK 34
  Future<void> requestPhotosAndStorage() async {
    final listPermission = <Permission>[];
    if (_isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        listPermission.add(Permission.storage);
      } else {
        listPermission.add(Permission.photos);
      }
    } else if (_isIos) {
      listPermission.add(Permission.storage);
      listPermission.add(Permission.photos);
    }

    Map<Permission, PermissionStatus> statuses = await [...listPermission].request();
    final currentMap = {...state};
    LogUtils.getInstance.d('statuses>> $statuses');
    currentMap[Permission.photos] = statuses[Permission.photos] ?? PermissionStatus.denied;
    currentMap[Permission.storage] = statuses[Permission.storage] ?? PermissionStatus.denied;
    LogUtils.getInstance.d('Request Permission >> $currentMap');
    state = currentMap;
  }
}
