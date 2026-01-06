import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Ganti sesuai alamat XAMPP Anda, contoh: http://10.0.2.2/sayur_app_backend
  static const String baseUrl = 'http://127.0.0.1/sayur_app_backend';

  static Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final resp = await http.post(Uri.parse('$baseUrl/register.php'), body: jsonEncode({'name': name, 'email': email, 'password': password}), headers: {'Content-Type': 'application/json'});
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    final resp = await http.post(Uri.parse('$baseUrl/login.php'), body: jsonEncode({'email': email, 'password': password}), headers: {'Content-Type': 'application/json'});
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> logout() async {
    final resp = await http.get(Uri.parse('$baseUrl/logout.php'));
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> sendMessage(int senderId, int receiverId, String message) async {
    final resp = await http.post(Uri.parse('$baseUrl/send_message.php'), body: jsonEncode({'sender_id': senderId, 'receiver_id': receiverId, 'message': message}), headers: {'Content-Type': 'application/json'});
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> getMessages(int user1, int user2) async {
    final resp = await http.get(Uri.parse('$baseUrl/get_messages.php?user1=$user1&user2=$user2'));
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> getUsers() async {
    final resp = await http.get(Uri.parse('$baseUrl/get_users.php'));
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> getNotifications(int userId) async {
    final resp = await http.get(Uri.parse('$baseUrl/get_notifications.php?user_id=$userId'));
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> setTyping(int userId, int targetId, bool isTyping) async {
    final resp = await http.post(Uri.parse('$baseUrl/set_typing.php'), body: jsonEncode({'user_id': userId, 'target_id': targetId, 'is_typing': isTyping ? 1 : 0}), headers: {'Content-Type': 'application/json'});
    return jsonDecode(resp.body);
  }

  static Future<Map<String, dynamic>> getTyping(int userId, int targetId) async {
    final resp = await http.get(Uri.parse('$baseUrl/get_typing.php?user_id=$userId&target_id=$targetId'));
    return jsonDecode(resp.body);
  }
}
