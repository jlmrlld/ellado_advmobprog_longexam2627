import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_font.dart';
import '../screens/detail_screen.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl =
        'https://thumbs.dreamstime.com/b/aerial-view-train-passing-famous-mountain-filisur-switzerland-landwasser-viaduct-world-heritage-express-swiss-336137602.jpg',
    this.atProfile = false,
    required this.date,
    this.imageUrl = '',
    required this.numOfLikes,

    // Added for DetailScreen
    this.postId = 0,
    this.userId = 0,
  });

  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final bool atProfile;

  // Added post and user IDs
  final int postId;
  final int userId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () {
        if (atProfile) {
          print('');
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                // Pass post and user IDs
                postId: postId,
                userId: userId,

                userName: name,
                postContent: description,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: profileImageUrl,
              ),
            ),
          );
        }
      },

      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            (profileImageUrl == '')
                ? icon
                : CircleAvatar(
                    radius: ScreenUtil().setSp(15),
                    backgroundImage: NetworkImage(profileImageUrl),
                  ),

            SizedBox(width: ScreenUtil().setWidth(10)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),

                  CustomFont(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: theme.colorScheme.onSurface,
                  ),

                  CustomFont(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: theme.colorScheme.onSurface,
                    fontStyle: FontStyle.italic,
                  ),

                  SizedBox(height: ScreenUtil().setHeight(5)),

                  CustomFont(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ],
              ),
            ),

            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}