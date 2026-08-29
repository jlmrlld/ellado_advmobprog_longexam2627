import 'dart:convert';
import 'package:http/http.dart';

import '../constants.dart';
import '../models/post.dart';

class PostService {
  //get list of posts from the API
  Future<List<Post>> getPosts({int limit = 30, int skip = 0}) async {
    final uri = Uri.parse('$host/posts?limit=$limit&skip=$skip');
    //sends GET request to the server
    final response = await get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    //check if the request was successful
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List postsJson = data['posts'] ?? [];
      //converts each JSON post into Post object
      return postsJson.map((p) => Post.fromJson(p)).toList();
    } else {
      throw Exception('Failed to load posts: ${response.statusCode}');
    }
  }

  //get all posts created by a specific user
  Future<List<Post>> getPostsByUserId(int userId) async {
    final uri = Uri.parse('$host/posts/user/$userId');

    //send a GET request to the server
    final response = await get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    //check if the request was successful
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      //gets the user posts from the response
      final List postsJson = data['posts'] ?? [];
      //convert each JSON post into post object
      return postsJson.map((p) => Post.fromJson(p)).toList();
    } else {
      throw Exception('Failed to loaduser posts: ${response.statusCode}');
    }
  }
}
