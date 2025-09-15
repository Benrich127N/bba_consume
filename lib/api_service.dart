import 'dart:convert';
import 'package:http/http.dart' as http;

Future<http.Response> registerUser(
  String email,
  String password,
  String confirmPassword,
  String role,
) async {
  final url = Uri.parse(
    'http://localhost/bba/backend/index.php/auth/register',
  ); // Replace with your API URL

  final body = jsonEncode({
    "email": email,
    "password": password,
    "confirm_password": confirmPassword,
    "role": role,
  });

  final response = await http.post(
    url,
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: body,
  );

  return response;
}
