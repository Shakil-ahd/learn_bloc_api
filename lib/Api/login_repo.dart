import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:learn_bloc_api/Model/login_req_model.dart';
import 'package:learn_bloc_api/Model/login_resp_model.dart';

class LoginRepository {
  final String baseUrl = "https://dummyjson.com/auth/login";

  Future<LoginRespModel?> login(String username, String password) async {
    try {
      LoginReqModel loginReqModel = LoginReqModel(
        username: username,
        password: password,
      );

      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(loginReqModel.toJson()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return LoginRespModel.fromJson(data);
      } else {
        throw Exception("Invalid credentials");
      }
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }
}
