class Post {
  final int id;
  final int postId;
  final int userId;
  final String body;
  final int likes;
  final int dislikes;
  final String createdAt;
  final String updatedAt;
  
  //Constructor used to create a Post object
  Post({
    required this.id,
    required this.postId,
    required this.userId,
    required this.body,
    required this.likes,
    required this.dislikes,
    required this.createdAt,
    required this.updatedAt,
  });

  //converts JSON data received from the API into a post object
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] ?? 0,
      postId: json['postId'] ?? json['post_id'] ?? 0,
      userId: json['userId'] ?? json['user_id'] ?? 0,
      body: json['body'] ?? '',
      //gets the number of likes
      likes: (json['reactions'] != null && json['reactions']['likes'] != null)
          ? (json['reactions']['likes'] as num).toInt()
          : (json['likes'] as num?)?.toInt() ?? 0,
      //gets the number of dislikes
      dislikes:
          (json['reactions'] != null && json['reactions']['dislikes'] != null)
          ? (json['reactions']['dislikes'] as num).toInt()
          : (json['dislikes'] as num?)?.toInt() ?? 0,
      //gets the date when the post was created
      createdAt: json['createdAt'] ?? json['created_at'] ?? '',
      //gets the date when the post was updated
      updatedAt: json['updatedAt'] ?? json['updated_at'] ?? '',
    );
  }

  //converts post object into JSOn format
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'body': body,
      'reactions': {'likes': likes, 'dislikes': dislikes},
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
