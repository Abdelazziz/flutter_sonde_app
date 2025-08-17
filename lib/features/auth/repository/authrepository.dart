import 'package:hospital_app/core/service/http_service.dart';
import 'package:hospital_app/features/auth/model/login_request.dart';
import 'package:hospital_app/features/auth/model/login_response.dart';
import 'package:hospital_app/utils/msg.dart';

class Authrepository {
  const Authrepository();

  final String _loginEndpoint = '/auth/login';

  Future<LoginResponse> login(String username, String password) async {
    final LoginRequest loginRequest = LoginRequest(
      username: username,
      password: password,
    );

    final HttpService httpService = HttpService();
    final loginResponse = await httpService.post<LoginResponse>(
      endpoint: _loginEndpoint,
      body: loginRequest.toJson(),
      fromJson: (json) => LoginResponse.fromJson(json),
    );

    if (loginResponse.token.isEmpty) {
      throw Exception(Msg.invalidCredentials);
    }

    return loginResponse;
  }
}
