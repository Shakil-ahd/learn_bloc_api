import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_bloc_api/Api/login_repo.dart';
import 'package:learn_bloc_api/Model/login_resp_model.dart';
import 'package:learn_bloc_api/Screens/Login/Bloc/login_event.dart';
import 'package:learn_bloc_api/Screens/Login/Bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState()) {
    on<LoginReqEvent>((event, emit) async {
      emit(LoginLoadingState());

      try {
        final LoginRespModel? response = await LoginRepository().login(
          event.loginReqModel?.username ?? "",
          event.loginReqModel?.password ?? "",
        );

        if (response != null) {
          emit(LoginLoadedState(loginRespModel: response));
        } else {
          emit(LoginErrorState(errorMsg: "Invalid username or password"));
        }
      } catch (e) {
        emit(LoginErrorState(errorMsg: e.toString()));
      }
    });
  }
}
