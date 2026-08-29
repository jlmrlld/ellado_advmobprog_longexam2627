import '../constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../widgets/custom_font.dart';
import '../models/comment.dart';
import '../services/comment_service.dart';

class DetailScreen extends StatefulWidget {
  //information about the selected post
  final int postId;
  final int userId;
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.postId,
    required this.userId,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.imageUrl = '',
    required this.profileImageUrl,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  //used to retrieve and add comments through the API
  final CommentService _commentService = CommentService();
  //used to read and clear the comment entered by the user
  final TextEditingController _commentController = TextEditingController();

  //current number of likes displayed on the screen
  late int _currentLikes;

  //stores list of comments retrieved from the API
  List<Comment> _comments = [];
  bool _commentsLoading = true;

  @override
  void initState() {
    super.initState();

    //initialize the like count using the number of likes
    _currentLikes = widget.numOfLikes;

    // Load comments for this post
    _loadComments();
  }

  // Load comments based on the current post ID
  Future<void> _loadComments() async {
    try {
      final comments = await _commentService.getCommentsByPostId(widget.postId);

      if (!mounted) return;

      setState(() {
        //saves the retrieved comments into the local list
        _comments = comments;
        _commentsLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _commentsLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load comments: $e')));
    }
  }

  //add a new comment
  Future<void> _addComment() async {
    final commentText = _commentController.text.trim();

    if (commentText.isEmpty) {
      return;
    }

    try {
      //add comment through the API
      final newComment = await _commentService.addComment(
        postId: widget.postId,
        userId: widget.userId,
        body: commentText,
      );

      if (!mounted) return;

      setState(() {
        //add the newly created comment at the beginning
        _comments.insert(0, newComment);
      });

      _commentController.clear();

      //notify the user that the comment was successfully added.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Comment added successfully!')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to add comment: $e')));
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //current application theme.
    final theme = Theme.of(context);

    return Scaffold(
      //uses the background color from the current theme.
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        title: CustomFont(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: theme.colorScheme.onPrimary,
        ),
      ),

      body: Container(
        color: theme.scaffoldBackgroundColor,
        height: ScreenUtil().screenHeight,
        //allows the post and comments section to scroll.
        child: SingleChildScrollView(
          child: Column(
            children: [
              // POST IMAGE
              if (widget.imageUrl.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: widget.imageUrl,
                  placeholder: (context, url) => Container(
                    height: 200.h,
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    height: 200.h,
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: Center(
                      child: Icon(Icons.error, color: theme.colorScheme.error),
                    ),
                  ),
                  fit: BoxFit.cover,
                ),

              SizedBox(height: ScreenUtil().setHeight(20)),

              //user information
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  children: [
                    widget.profileImageUrl.isEmpty
                        ? Icon(
                            Icons.person,
                            size: 50,
                            color: theme.colorScheme.onSurface,
                          )
                        : CircleAvatar(
                            radius: ScreenUtil().setSp(25),
                            backgroundImage: CachedNetworkImageProvider(
                              widget.profileImageUrl,
                            ),
                          ),

                    SizedBox(width: ScreenUtil().setWidth(10)),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomFont(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(20),
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),

                          Row(
                            children: [
                              CustomFont(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(15),
                                color: theme.colorScheme.onSurface.withOpacity(
                                  0.6,
                                ),
                              ),

                              SizedBox(width: ScreenUtil().setWidth(3)),

                              Icon(
                                Icons.public,
                                color: theme.colorScheme.onSurface.withOpacity(
                                  0.6,
                                ),
                                size: ScreenUtil().setSp(18),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Icon(Icons.more_horiz, color: theme.colorScheme.onSurface),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(15)),

              //post content
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                alignment: Alignment.centerLeft,
                child: CustomFont(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: theme.colorScheme.onSurface,
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(20)),

              Divider(color: theme.dividerColor),

              //like / comment / share
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // LIKE
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _currentLikes++;
                        });

                        print('Liked! Count: $_currentLikes');
                      },
                      icon: Icon(
                        Icons.thumb_up,
                        color: theme.colorScheme.primary,
                      ),
                      label: CustomFont(
                        text: _currentLikes == 0
                            ? 'Like!'
                            : _currentLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: theme.colorScheme.primary,
                      ),
                    ),

                    //comment
                    TextButton.icon(
                      onPressed: () {
                        // Focus the comment text field
                        FocusScope.of(context).requestFocus(FocusNode());
                      },
                      icon: Icon(
                        Icons.comment,
                        color: theme.colorScheme.primary,
                      ),
                      label: CustomFont(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: theme.colorScheme.primary,
                      ),
                    ),

                    //share
                    TextButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Share button clicked')),
                        );
                      },
                      icon: Icon(Icons.redo, color: theme.colorScheme.primary),
                      label: CustomFont(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),

              Divider(color: theme.dividerColor),

              //add comment
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        maxLines: 3,
                        minLines: 1,
                        style: TextStyle(color: theme.colorScheme.onSurface),
                        decoration: InputDecoration(
                          hintText: 'Write a comment...',
                          hintStyle: TextStyle(
                            color: theme.colorScheme.onSurface.withOpacity(0.6),
                          ),
                          filled: true,
                          fillColor: theme.colorScheme.surfaceContainerHighest,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: theme.dividerColor),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),

                            borderSide: BorderSide(color: theme.dividerColor),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),

                            borderSide: BorderSide(
                              color: theme.colorScheme.primary,
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    IconButton(
                      onPressed: _addComment,
                      icon: Icon(Icons.send, color: theme.colorScheme.primary),
                    ),
                  ],
                ),
              ),

              //comments title
              Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: CustomFont(
                  text: 'Comments (${_comments.length})',
                  fontSize: ScreenUtil().setSp(18),
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),

              //comments
              _commentsLoading
                  ? Padding(
                      padding: EdgeInsets.all(30),
                      child: CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      ),
                    )
                  : _comments.isEmpty
                  ? Padding(
                      padding: EdgeInsets.all(30),
                      child: Text(
                        'No comments yet.',
                        style: TextStyle(
                          color: theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                    )
                  //display all retrieve comments
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _comments.length,
                      itemBuilder: (context, index) {
                        final comment = _comments[index];

                        return Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: theme.colorScheme.surface,
                                child: Icon(
                                  Icons.person,
                                  color: theme.colorScheme.onSurface
                                      .withOpacity(0.6),
                                ),
                              ),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    //display user id
                                    Text(
                                      'User ${comment.userId}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    //display actual comment
                                    Text(
                                      comment.body,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
