import 'dart:convert';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';
import '../models/user.dart';

class UserService {
  //stores the latest user API response data in the memory
  Map<String, dynamic> data = {};

  //sends the username and password to DummyJSON login API
  Future<Map<String, dynamic>> loginUser(
    String username,
    String password,
  ) async {
    //send POST request
    final response = await post(
      Uri.parse('$host/auth/login'),
      //tells the API that the request body is in JSON format
      headers: {'Content-Type': 'application/json'},
      //converts username and password into JSON
      body: jsonEncode({
        'username': username,
        'password': password,
        'expiresInMins': 60,
      }),
    );

    if (response.statusCode == 200) {
      //converts API JSOn response into Dart Map
      data = jsonDecode(response.body);
      await saveUserData(data);
      return data;
    } else {
      throw Exception(response.body);
    }
  }

  //saves the logged in user information using SharedPreferences
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    //get the SharedPreferences instance used for local storage
    final prefs = await SharedPreferences.getInstance();

    //convert API response into the User model
    final user = User.fromJson(userData);

    //save the user's basic information locally
    await prefs.setInt('id', user.id);
    await prefs.setString('username', user.username);
    await prefs.setString('email', user.email);
    await prefs.setString('firstName', user.firstName);
    await prefs.setString('lastName', user.lastName);
    await prefs.setString('gender', user.gender);
    await prefs.setString('image', user.image);

    //save the authentication tokens
    await prefs.setString('accessToken', user.accessToken);
    await prefs.setString('refreshToken', user.refreshToken);

    //make sure that the token is still saved
    if (userData.containsKey('token')) {
      await prefs.setString('token', userData['token'] ?? '');
    } else if (user.accessToken.isNotEmpty){
      await prefs.setString('token', user.accessToken);
    }
  }

  //retrieves the saved user information from SharedPreferences
  Future<Map<String, dynamic>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();

    //return all saved user information as a Map
    return {
      'id': prefs.getInt('id') ?? 0,
      'username': prefs.getString('username') ?? '',
      'email': prefs.getString('email') ?? '',
      'firstName': prefs.getString('firstName') ?? '',
      'lastName': prefs.getString('lastName') ?? '',
      'gender': prefs.getString('gender') ?? '',
      'image': prefs.getString('image') ?? '',
      'accessToken': prefs.getString('accessToken') ?? '',
      'refreshToken': prefs.getString('refreshToken') ?? '',
      'token': prefs.getString('token') ?? prefs.getString('accessToken') ?? '',
    };
  }

  //this allows screens such as ProfileScreen 
  //to work with a User object instead of a raw Map.
  Future<User> getUser() async {
    final userData = await getUserData();
    return User.fromJson(userData);
  }

  //if an authentication token exists in local storage.
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('accessToken') ?? prefs.getString('token');
    return token != null && token.isNotEmpty;
  }

  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    } catch (e) {
      throw Exception('Failed to log out: $e');
    }
  }
}