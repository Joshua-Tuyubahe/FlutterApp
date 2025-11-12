import 'dart:convert'; 
import 'package:http/http.dart' as http; 
import '../models/user_model.dart'; 
 
class ApiService { 
 final String baseUrl = "http://192.168.1.106/flutter_api";

 
  Future<List<User>> getUsers() async { 
    final response = await http.get(Uri.parse("$baseUrl/read.php")); 
    if (response.statusCode == 200) { 
      List jsonResponse = json.decode(response.body); 
      return jsonResponse.map((user) => User.fromJson(user)).toList(); 
    } else { 
      throw Exception("Failed to load users"); 
    } 
  } 
 
  Future<bool> createUser(String name, String email, String phone) async { 
    final response = await http.post( 
      Uri.parse("$baseUrl/create.php"), 
      body: {"name": name, "email": email, "phone": phone}, 
    ); 
    return json.decode(response.body)["success"]; 
  } 
 
  Future<bool> updateUser(String id, String name, String email, String 
phone) async { 
    final response = await http.post( 
      Uri.parse("$baseUrl/update.php"), 
      body: {"id": id, "name": name, "email": email, "phone": phone}, 
    ); 
    return json.decode(response.body)["success"]; 
  } 
 
  Future<bool> deleteUser(String id) async { 
    final response = await http.post( 
      Uri.parse("$baseUrl/delete.php"), 
      body: {"id": id}, 
    ); 
    return json.decode(response.body)["success"]; 
  } 
} 
