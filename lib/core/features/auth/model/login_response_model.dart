import 'package:flover_hub/core/components/utils/package_export.dart';

class LoginResponseModel {
  final String? message;
  final AuthResponse? data;
  final bool? authenticated;

  LoginResponseModel({this.message, this.data, this.authenticated = false});
}
