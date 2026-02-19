import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/user_model.dart';

class AuthApiService {
  final String baseUrl = "https://6995bb0fb081bc23e9c44026.mockapi.io/Users";

  Future<UserModel?> register(String email, String password) async {
    final checkUri = Uri.parse(
      baseUrl,
    ).replace(queryParameters: {"email": email});

    final checkResponse = await http.get(checkUri);

    if (checkResponse.statusCode == 200) {
      final List existingUsers = jsonDecode(checkResponse.body);
      if (existingUsers.isNotEmpty) {
        return null; 
      }
    }
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );
    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return UserModel.fromJson(data);
    }
    return null;
  }

  Future<UserModel?> login(String email, String password) async {
    final uri = Uri.parse(baseUrl).replace(queryParameters: {"email": email});
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      if (data.isNotEmpty) {
        final user = UserModel.fromJson(data.first);
        if (user.password == password) {
          return user;
        }
      }
    }
    return null;
  }
}
