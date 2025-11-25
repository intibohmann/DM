import 'dart:io';
import 'package:http/http.dart' as http;


Future<bool> hasConnection({String testUrl = 'https://www.google.com'}) async {
  try {
    final result = await InternetAddress.lookup('google.com');
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      return true;
    }
  } on SocketException catch (_) {
    return false;
  }
  return false;
}

Future<http.Response?> safeGet(String url, {Map<String, String>? headers}) async {
  try {
    final response = await http.get(Uri.parse(url), headers: headers);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    } else {
      print('Erro na requisição GET: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('Falha na requisição GET: $e');
    return null;
  }
}

Future<http.Response?> safePost(String url, {Map<String, String>? headers, Object? body}) async {
  try {
    final response = await http.post(Uri.parse(url), headers: headers, body: body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    } else {
      print('Erro na requisição POST: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('Falha na requisição POST: $e');
    return null;
  }
}

void showMessage(String message) {
  print('$message');
}
