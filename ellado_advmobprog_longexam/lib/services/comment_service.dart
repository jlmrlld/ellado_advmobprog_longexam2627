import 'dart:convert';
import 'package:http/http.dart';

import '../constants.dart';
import '../models/comment.dart';

class CommentService {
  //get comments for a specific post
  Future<List<Comment>> getCommentsByPostId(int postId) async {
    final uri = Uri.parse('$host/comments/post/$postId');

    //sends a GET request
    final response = await get(
      uri,
      headers: {
        'Content-Type': 'application/json',
      },
    );

    //check if the request is successful
    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
          jsonDecode(response.body);

      //gets the comments list from the response
      final List commentsJson = data['comments'] ?? [];

      //converts JSON comment into comment object
      return commentsJson
          .map((comment) => Comment.fromJson(comment))
          .toList();
    } else {
      throw Exception(
        'Failed to load comments: ${response.statusCode}',
      );
    }
  }

  //add a comment to a post
  Future<Comment> addComment({
    required String body,
    required int postId,
    required int userId,
  }) async {
    //creates the API url for adding comment
    final uri = Uri.parse('$host/comments/add');

    //send POST request
    final response = await post(
      uri,
      headers: {
        'Content-Type': 'application/json',
      },
      //send comment information as JSON
      body: jsonEncode({
        'body': body,
        'postId': postId,
        'userId': userId,
      }),
    );

    //check if the comment was added
    if (response.statusCode == 201) {
      final Map<String, dynamic> data =
          jsonDecode(response.body);

      //converts the response into a comment object
      return Comment.fromJson(data);
    } else {
      throw Exception(
        'Failed to add comment: ${response.statusCode}',
      );
    }
  }
}