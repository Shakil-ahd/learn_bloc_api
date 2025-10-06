// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:learn_bloc_api/Model/login_req_model.dart';

abstract class LoginEvent extends Equatable {}

class LoginReqEvent extends LoginEvent {
  LoginReqModel? loginReqModel;

  LoginReqEvent({this.loginReqModel});
  @override
  List<Object?> get props => [loginReqModel];
}
