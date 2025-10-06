// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:learn_bloc_api/Model/login_resp_model.dart';

abstract class LoginState extends Equatable {}

class LoginInitialState extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginLoadingState extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginLoadedState extends LoginState {
  LoginRespModel? loginRespModel;
  LoginLoadedState({this.loginRespModel});
  @override
  List<Object?> get props => [loginRespModel];
}

class LoginErrorState extends LoginState {
  String? errorMsg;
  LoginErrorState({this.errorMsg});

  @override
  List<Object?> get props => [errorMsg];
}
