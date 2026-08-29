import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../constants.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_dialogs.dart';
import '../services/user_service.dart';
import '../models/user.dart';
import '../services/post_service.dart';
import '../models/post.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  //handles communication with the API and saved user data
  final UserService _userService = UserService();

  final PostService _postService = PostService();

  List<Post> _posts = [];
  bool _postsLoading = true;

  //stores logged-in user information
  User? _user;
  bool _isLoading = true;

  //controls the Posts, About, and Photos tabs
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);

    //loads the logged-in user's information
    _loadUser();
  }

  //loads saved user data
  Future<void> _loadUser() async {
    try {
      //get logged in user
      final user = await _userService.getUser();

      //get posts using the logged in user id
      final posts = await _postService.getPostsByUserId(user.id);

      if (!mounted) return;

      setState(() {
        _user = user;
        _posts = posts;
        _isLoading = false;
        _postsLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _postsLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load profile: $e')));
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  //photos tab
  Widget _photos() {
    final theme = Theme.of(context);

    final List<String> photos = [
      'https://static.shanghaidisneyresort.com/tridion/prod/en/system/images/shdr-att-enchanted-storybook-castle-hero-new_tcm1871-114800.jpg',
      'https://s-light.tiket.photos/t/01E25EBZS3W0FY9GTG6C42E1SE/rsfit19201280gsm/events/2021/09/30/c2499dc3-ee3e-45d9-a211-c07c0485c60f-1632973772362-1731367f013c25a56feef5d8c58bde18.jpg',
      'https://afar.brightspotcdn.com/dims4/default/be8e2a6/2147483647/strip/true/crop/3000x1592+0+213/resize/1440x764!/quality/90/?url=https%3A%2F%2Fk3-prod-afar-media.s3.us-west-2.amazonaws.com%2Fbrightspot%2F1f%2F58%2F349510d34220a70218ec7bb92600%2Ftravelguides-beijing-meiqianbao-shutterstock.jpg',
      'https://www.civitatis.com/blog/wp-content/uploads/2024/08/shutterstock_2345265717-1280x854.jpg',
      'https://discovery.s14-host.com/media/1284/conversions/c4dmDEEOT4k2h841rHkc0drkb1748B-metaMjcuanBn--blog_show.jpg',
      'https://www.baconismagic.ca/wp-content/uploads/2024/11/santa-Fe-Beach.jpg',
    ];

    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photos.map((imageUrl) {
        return GestureDetector(
          onTap: () => customShowImageDialog(context, imageUrl: imageUrl),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: theme.colorScheme.surfaceContainerHighest,
                child: Center(
                  child: CircularProgressIndicator(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              errorWidget: (context, url, error) {
                return Icon(
                  Icons.broken_image,
                  color: theme.colorScheme.onSurface,
                );
              },
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    //show loading indicator while retrieving user data
    if (_isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator(
        color: theme.colorScheme.primary,
      )));
    }

    //show error message if user data could not be loaded
    if (_user == null) {
      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Center(child: Text(
          'Unable to load user information.',
          style: TextStyle(
            color: theme.colorScheme.onSurface,
          ),
        )),
      );
    }

    //logged-in user's name
    final String dynamicName = '${_user!.firstName} ${_user!.lastName}';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Cover photo and profile picture
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: CachedNetworkImage(
                        imageUrl:
                            'https://media.istockphoto.com/id/2166773378/photo/autumn-on-lake-gosau-in-salzkammergut-austria.jpg?s=2048x2048&w=is&k=20&c=LQBGBz794M3dkYVPSpgkfxr95VFCLpVe_TPdRjuFA1Y=',
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: theme.colorScheme.surfaceContainerHighest,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) {
                          return Icon(
                            Icons.broken_image, 
                            size: 80, 
                            color: theme.colorScheme.onSurface,
                          );
                        },
                      ),
                    ),

                    //profile picture from logged-in user
                    Positioned(
                      bottom: -50,
                      left: ScreenUtil().setWidth(20),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: theme.colorScheme.surfaceContainerHighest,
                            backgroundImage: _user!.image.isNotEmpty
                                ? NetworkImage(_user!.image)
                                : null,
                            child: _user!.image.isEmpty
                                ? Icon(
                                    Icons.person,
                                    size: 50,
                                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                                  )
                                : null,
                          ),

                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: theme.colorScheme.surfaceContainerHighest,
                              child: Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 55),

                //user information
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(28),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: dynamicName,
                        fontWeight: FontWeight.bold,
                        fontSize: ScreenUtil().setSp(20),
                        color: theme.colorScheme.onSurface,
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 32.h,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.colorScheme.primary,
                                  foregroundColor: theme.colorScheme.onPrimary,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                                child: Text(
                                  'Follow',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: 10.w),

                          Expanded(
                            child: SizedBox(
                              height: 32.h,
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: theme.colorScheme.primary,
                                  side: BorderSide(
                                    color: theme.colorScheme.primary,
                                    width: 1.5,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                                child: Text(
                                  'Message',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),

                //tab bar
                TabBar(
                  controller: _tabController,
                  indicatorColor: theme.colorScheme.primary,
                  labelColor: theme.colorScheme.primary,
                  unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.6),
                  tabs: [
                    Tab(
                      child: CustomFont(
                        text: 'Posts',
                        fontSize: 15,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'About',
                        fontSize: 15,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'Photos',
                        fontSize: 15,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],

        body: TabBarView(
          controller: _tabController,
          children: [
            // POSTS TAB
            _postsLoading
                ? Center(child: CircularProgressIndicator(
                  color: theme.colorScheme.primary,
                ))
                : _posts.isEmpty
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.all(30),
                      child: Text(
                        'No posts available.',
                        style: TextStyle(
                          fontSize: 16, 
                          color: theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: _posts.length,
                    itemBuilder: (context, index) {
                      final post = _posts[index];

                      return PostCard(
                        //post ID needed to load comments for this specific post
                        postId: post.id,

                        //user ID of the person who created the post
                        userId: post.userId,

                        //display the logged-in user's name
                        userName: '${_user!.firstName} ${_user!.lastName}',

                        //display the post content
                        postContent: post.body,

                        //use likes from the Post model
                        numOfLikes: post.likes,

                        //display the post ID as the date placeholder
                        date: 'Post #${post.id}',

                        //use the logged-in user's profile picture
                        profileImageUrl: _user!.image,
                      );
                    },
                  ),

            //about tab
            ListView(
              padding: const EdgeInsets.all(20),
              children: const [
                AboutItem(
                  icon: Icons.person,
                  title: 'Bio',
                  content: 'Just keep going🙂',
                ),
                AboutItem(
                  icon: Icons.school,
                  title: 'Education',
                  content:
                      'BS Information Technology at National University-Manila',
                ),
                AboutItem(
                  icon: Icons.favorite,
                  title: 'Interests',
                  content: 'Travel, Kdrama, Sports',
                ),
              ],
            ),

            //photos tab
            _photos(),
          ],
        ),
      ),
    );
  }
}

class AboutItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const AboutItem({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: title,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
                const SizedBox(height: 5),
                CustomFont(
                  text: content.isEmpty ? 'Not provided' : content,
                  fontSize: 14,
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
