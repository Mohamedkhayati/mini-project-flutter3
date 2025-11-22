import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

const String baseUrl = "http://localhost:8080"; // use "localhost" for desktop/web

class ApiService {
  // --- AUTH ---
  Future<String?> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      String token = body['token'];
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('jwt', token);
      return token;
    }
    return null;
  }

  Future<bool> register(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    return response.statusCode == 200;
  }

  // --- TEAMS ---
  Future<List<dynamic>> getTeams() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('jwt');
    final response = await http.get(
      Uri.parse('$baseUrl/api/teams'),
      headers: token != null ? {'Authorization': 'Bearer $token'} : {},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return [];
  }

  Future<bool> addTeam(String name) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('jwt');
    final response = await http.post(
      Uri.parse('$baseUrl/api/teams'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json'
      },
      body: jsonEncode({'name': name}),
    );
    print("AddTeam status: ${response.statusCode}");
    print("AddTeam body: ${response.body}");
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> deleteTeam(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('jwt');
    final response = await http.delete(
      Uri.parse('$baseUrl/api/teams/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return response.statusCode == 200 || response.statusCode == 204;
  }

  // --- PLAYERS ---
  Future<List<dynamic>> getPlayers() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('jwt');
    final response = await http.get(
      Uri.parse('$baseUrl/api/players'),
      headers: token != null ? {'Authorization': 'Bearer $token'} : {},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return [];
  }

  Future<bool> addPlayer(String name, String position, int teamId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('jwt');
    final response = await http.post(
      Uri.parse('$baseUrl/api/players'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json'
      },
      body: jsonEncode({'name': name, 'position': position, 'team': {'id': teamId}}),
    );
    print("AddPlayer status: ${response.statusCode}");
    print("AddPlayer body: ${response.body}");
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> deletePlayer(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('jwt');
    final response = await http.delete(
      Uri.parse('$baseUrl/api/players/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return response.statusCode == 200 || response.statusCode == 204;
  }
}
