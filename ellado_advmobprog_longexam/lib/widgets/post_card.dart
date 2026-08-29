import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../constants.dart';
import 'custom_font.dart';

import '../screens/detail_screen.dart';
import '../widgets/custom_inkwell_button.dart';

class PostCard extends StatefulWidget {
  // Post information
  final int postId;
  final int userId;

  final String userName;
  final String postContent;
  final String date;
  int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;
  final String adsMarket;

  PostCard({
    super.key,
    required this.postId,
    required this.userId,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.adsMarket = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  @override
  Widget build(BuildContext context) {
    //get current app theme
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailScreen(
            //pass post ID and user ID
            postId: widget.postId,
            userId: widget.userId,
            userName: widget.userName,
            postContent: widget.postContent,
            date: widget.date,
            numOfLikes: widget.numOfLikes,
            imageUrl: widget.imageUrl,
            profileImageUrl: widget.profileImageUrl,
          ),
        ),
      ),

      child: Card(
        color: theme.cardColor,
        margin: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //user information
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //profile image
                  (widget.profileImageUrl == '')
                      ? Icon(Icons.person, color: theme.colorScheme.onSurface,)
                      : ClipOval(
                          child: CachedNetworkImage(
                            fit: BoxFit.cover,
                            width: 30,
                            height: 30,
                            imageUrl: widget.profileImageUrl,
                            progressIndicatorBuilder:
                                (context, url, downloadProgress) =>
                                    CircularProgressIndicator(
                                      color: FB_DARK_PRIMARY,
                                      value: downloadProgress.progress,
                                    ),
                            errorWidget: (context, url, error) =>
                                Icon(Icons.error, size: 100.sp, color: theme.colorScheme.error,),
                          ),
                        ),

                  SizedBox(width: ScreenUtil().setWidth(10)),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),

                      Row(
                        children: [
                          CustomFont(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: theme.colorScheme.onSurface.withOpacity(0.6),
                          ),

                          SizedBox(width: ScreenUtil().setWidth(3)),

                          Icon(
                            Icons.public,
                            color: theme.colorScheme.onSurface.withOpacity(0.6),
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const Spacer(),

                  Icon(Icons.more_horiz, color: theme.colorScheme.onSurface),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              //post content
              CustomFont(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: theme.colorScheme.onSurface,
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              //post image
              (widget.imageUrl == '')
                  ? SizedBox(height: ScreenUtil().setHeight(0.1))
                  : Align(
                      alignment: Alignment.center,
                      child: CachedNetworkImage(
                        imageUrl: widget.imageUrl,
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) =>
                                CircularProgressIndicator(
                                  color: FB_DARK_PRIMARY,
                                  value: downloadProgress.progress,
                                ),
                        errorWidget: (context, url, error) =>
                            Icon(Icons.error, size: 100.sp, color: theme.colorScheme.error),
                      ),
                    ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              //like / comment / share
              (widget.adsMarket != '')
                  ? const SizedBox()
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // LIKE
                        TextButton.icon(
                          onPressed: () {
                            print('Liked Post ${widget.postId}');

                            setState(() {
                              widget.numOfLikes++;
                            });
                          },
                          icon: Icon(
                            Icons.thumb_up,
                            color: theme.colorScheme.primary,
                          ),
                          label: CustomFont(
                            text: widget.numOfLikes == 0
                                ? 'Like'
                                : widget.numOfLikes.toString(),
                            fontSize: ScreenUtil().setSp(12),
                            color: theme.colorScheme.primary,
                          ),
                        ),

                        //comment
                        TextButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  postId: widget.postId,
                                  userId: widget.userId,
                                  userName: widget.userName,
                                  postContent: widget.postContent,
                                  date: widget.date,
                                  numOfLikes: widget.numOfLikes,
                                  imageUrl: widget.imageUrl,
                                  profileImageUrl: widget.profileImageUrl,
                                ),
                              ),
                            );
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
                          onPressed: () {},
                          icon: Icon(Icons.redo, color: theme.colorScheme.primary),
                          label: CustomFont(
                            text: 'Share',
                            fontSize: ScreenUtil().setSp(12),
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),

              //write a comment
              (widget.adsMarket != '')
                  ? const SizedBox()
                  : Row(
                      children: [
                        const Icon(Icons.person),

                        SizedBox(width: ScreenUtil().setWidth(10)),

                        Container(
                          padding: EdgeInsets.fromLTRB(
                            ScreenUtil().setSp(10),
                            0,
                            0,
                            0,
                          ),
                          alignment: Alignment.centerLeft,
                          height: ScreenUtil().setHeight(25),
                          width: ScreenUtil().setWidth(330),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.all(
                              Radius.circular(ScreenUtil().setSp(10)),
                            ),
                          ),
                          child: CustomFont(
                            text: 'Write a comment...',
                            fontSize: ScreenUtil().setSp(11),
                            color: theme.colorScheme.onSurface.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),

              //advertisement details
              (widget.adsMarket != '')
                  ? Container(
                      padding: EdgeInsets.all(5.sp),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomFont(
                                text: 'MORE DETAILS',
                                fontSize: 17.sp,
                                color: theme.colorScheme.onSurface,
                              ),
                              CustomFont(
                                text: widget.adsMarket,
                                fontSize: 17.sp,
                                color: theme.colorScheme.onSurface,
                                fontWeight: FontWeight.bold,
                              ),
                            ],
                          ),

                          CustomInkwellButton(
                            width: 90.w,
                            height: 40.h,
                            icon: Icon(
                              Icons.arrow_right_alt,
                              color: theme.colorScheme.onSurface,
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  postId: widget.postId,
                                  userId: widget.userId,
                                  userName: widget.userName,
                                  postContent: widget.postContent,
                                  date: widget.date,
                                  numOfLikes: widget.numOfLikes,
                                  imageUrl: widget.imageUrl,
                                  profileImageUrl: widget.profileImageUrl,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),

              (widget.adsMarket != '')
                  ? const SizedBox()
                  : SizedBox(height: ScreenUtil().setHeight(10)),

              //view comments
              (widget.adsMarket != '')
                  ? const SizedBox()
                  : GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(
                              postId: widget.postId,
                              userId: widget.userId,
                              userName: widget.userName,
                              postContent: widget.postContent,
                              date: widget.date,
                              numOfLikes: widget.numOfLikes,
                              imageUrl: widget.imageUrl,
                              profileImageUrl: widget.profileImageUrl,
                            ),
                          ),
                        );
                      },
                      child: CustomFont(
                        text: 'View comments',
                        fontSize: ScreenUtil().setSp(12),
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
