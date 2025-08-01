import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

part 'device_info_state.dart';

class DeviceInfoCubit extends Cubit<DeviceInfoState> {
  final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  DeviceInfoCubit() : super(DeviceInfoInitial());

  Future<Map<String, dynamic>> _getDeviceData() async {
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await _deviceInfoPlugin.androidInfo;
      return {
        "id": androidInfo.id, // Alternative to IMEI
        "brand": androidInfo.brand,
        "model": androidInfo.model,
        "manufacturer": androidInfo.manufacturer,
        "sdkVersion": androidInfo.version.sdkInt.toString(),
      };
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await _deviceInfoPlugin.iosInfo;
      return {
        "identifier": iosInfo.identifierForVendor, // Alternative to IMEI
        "name": iosInfo.name,
        "model": iosInfo.model,
        "systemVersion": iosInfo.systemVersion,
      };
    }
    return {"error": "Unsupported platform"};
  }
}
