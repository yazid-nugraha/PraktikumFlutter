import 'package:belajarflutter/helpers/api.dart';
import 'package:belajarflutter/helpers/api_url.dart';
import 'package:belajarflutter/model/login.dart';

class LoginBloc {
  static Future<Login> login({
    required String email,
    required String password,
  }) async {
    String apiUrl = ApiUrl.login;
    var body = {
      "email": email,
      "password": password,
    };
    var response = await Api().post(apiUrl, body);
    if (response is! Map<String, dynamic>) {
      throw Exception("Format respons login tidak valid");
    }
    return Login.fromJson(response);
  }
}
