import 'dart:io';
import 'package:http/http.dart' as http;

/// Verifica se o dispositivo está conectado à internet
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

/// Faz uma requisição GET com tratamento de erros
Future<http.Response?> safeGet(String url, {Map<String, String>? headers}) async {
  try {
    final response = await http.get(Uri.parse(url), headers: headers);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    } else {
      print('❌ Erro na requisição GET: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('⚠️ Falha na requisição GET: $e');
    return null;
  }
}

/// Faz uma requisição POST com tratamento de erros
Future<http.Response?> safePost(String url, {Map<String, String>? headers, Object? body}) async {
  try {
    final response = await http.post(Uri.parse(url), headers: headers, body: body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    } else {
      print('❌ Erro na requisição POST: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('⚠️ Falha na requisição POST: $e');
    return null;
  }
}

/// Helper para exibir mensagens de log amigáveis
void showMessage(String message) {
  print('💡 $message');
}
