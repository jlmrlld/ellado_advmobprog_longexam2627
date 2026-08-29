import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  //manual notification data
  final List<Map<String, dynamic>> notifications = [
    {
      'name': 'James Kim',
      'post': 'Hello',
      'description': 'mentioned you in a comment.',
      'date': 'Just now',
      'likes': 3,
    },
    {
      'name': 'Rouhan Xu',
      'post': 'Finally',
      'description': 'shared your post.',
      'date': '5 mins ago',
      'likes': 10,
    },
    {
      'name': 'Mikhaela Jane',
      'post': 'Liked your post',
      'description': 'Merry Christmas Everyone!',
      'date': 'Yesterday',
      'likes': 25,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: theme.scaffoldBackgroundColor,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];

          return Column(
            children: [
              CustomInformation(
                name: notif['name'],
                post: notif['post'],
                description: notif['description'],
                date: notif['date'],
                numOfLikes: notif['likes'],
              ),
              Divider(
                height: 1,
                color: theme.dividerColor,
              ),
            ],
          );
        },
      ),
    );
  }
}
