import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://127.0.0.1:8000", // ✅ WEB ke liye correct
    ),
  );

  String? token;

  // 🔐 Signup
  Future signup(String username, String password, String role) async {
    return await _dio.post(
      "/signup",
      queryParameters: {
        "username": username,
        "password": password,
        "role": role,
      },
    );
  }

  // 🔐 Login
  Future signin(String username, String password) async {
    try {
      final res = await _dio.post(
        "/signin",
        queryParameters: {"username": username, "password": password},
      );

      token = res.data["access_token"];
      return res;
    } catch (e) {
      print("LOGIN ERROR: $e");
      rethrow;
    }
  }

  // 🔐 Protected
  Future getProtected() async {
    return await _dio.get(
      "/protected",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  Future getAdmin() async {
    return await _dio.get(
      "/admin-area",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  Future getUser() async {
    return await _dio.get(
      "/user-area",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  Future getRateLimited() async {
    return await _dio.get(
      "/rate-limited",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  Future getProxy() async {
    return await _dio.get(
      "/proxy",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }
}
