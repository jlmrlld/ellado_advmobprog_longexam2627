import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/post_card.dart';
import '../services/post_service.dart';
import '../models/post.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  //service used to communicate with the API and retrieve posts
  final PostService _postService = PostService();

  //stores the list of posts
  List<Post> _posts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPosts(); //loads the posts if the newsfeed is opened
  }

  //retrieves posts from the API
  Future<void> _loadPosts() async {
    try {
      //up to 150 posts
      final posts = await _postService.getPosts(limit: 150, skip: 0);

      if (!mounted) return;

      setState(() {
        //saves the retrieved posts
        _posts = posts;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        //stopd loading indicator if error occurs
        _isLoading = false;
      });

      //display error message
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load posts: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    //get the current theme
    final theme = Theme.of(context);

    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: theme.colorScheme.primary,
        )
      );
    }

    //display a message when API returns
    if (_posts.isEmpty) {
      return Center(
        child: Text(
          'No posts available',
          style: TextStyle(
            fontSize: 16, 
            color: theme.colorScheme.onSurface
          ),
        ),
      );
    }

    //stores all widgets that will be displayed in the feed
    List<Widget> feed = [];

    for (int i = 0; i < _posts.length; i++) {
      final post = _posts[i];

      feed.add(
        PostCard(
          postId: post.id,
          userId: post.userId,
          userName: 'User ${post.userId}',
          postContent: post.body,
          numOfLikes: post.likes,
          date: 'Post #${post.id}',
          profileImageUrl: '',
        ),
      );

      if (i < 1) {
        feed.add(const AdvertisementSection());
      }
    }

    //displays the posts and advertisement
    return ListView(children: feed);
  }
}

//display promotional content using carousel
class AdvertisementSection extends StatelessWidget {
  const AdvertisementSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "Advertisement / Promotion",
            style: TextStyle(
              fontSize: 16.sp, 
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 308.h,
            padEnds: false,
          ),
          items: carouselItems(),
        ),
        SizedBox(height: 20.h),
      ],
    );
  }

  List<Widget> carouselItems() {
    return [
      PostCard(
        postId: 0,
        userId: 0,
        userName: 'Agoda',
        imageUrl:
            'https://images.contentstack.io/v3/assets/blt06f605a34f1194ff/blt9610c59c9fbe1449/68501f319fd25f2cf6055455/Shanghai_Night-HEADER_MOBILE.jpg?format=webp&quality=60&width=1440',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxep9DUDXn1cobmS3-j1SUM7dlifm_q39R2g&s',
        postContent: 'Trip to Shanghai',
        date: 'October 11',
        adsMarket: 'Sayo na ito!',
      ),
      PostCard(
        postId: 0,
        userId: 0,
        userName: 'Shopee',
        imageUrl:
            'https://cdn.thewirecutter.com/wp-content/media/2025/09/BG-IPHONE-2048px_IPHONE-17-PRO-MAX_BACK.jpg?auto=webp&quality=75&width=1024',
        profileImageUrl:
            'https://www.rappler.com/tachyon/2021/12/shopee_logo.jpeg',
        postContent: 'IPhone 17 Pro Max',
        date: 'October 11',
        adsMarket: 'Promo ngayon!',
      ),
      PostCard(
        postId: 0,
        userId: 0,
        userName: 'Amazon',
        imageUrl:
            'https://www.rappler.com/tachyon/2020/09/49996223756_e2146cc2f1_h.jpg',
        profileImageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQT6ppYvn4kCipfwvI3NG3v4eXyH3EGxtRJnA&s',
        postContent: 'Play Station 5',
        date: 'October 11',
        adsMarket: 'Sale na!',
      ),
      PostCard(
        postId: 0,
        userId: 0,
        userName: 'CLN',
        imageUrl:
            'https://www.cln.com.ph/cdn/shop/files/about-us-banner_1.jpg?v=1758524643&width=2000',
        profileImageUrl:
            'https://d3up48wss6lvj.cloudfront.net/data/uploads/2020/07/CLN.jpg',
        postContent: 'Bag',
        date: 'October 11',
        adsMarket: 'Limited offer!',
      ),
      PostCard(
        postId: 0,
        userId: 0,
        userName: 'Grab',
        imageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRR7l1oIX6ck2C2T1zA9-sPyxazjE0GFb-I4A&s',
        profileImageUrl:
            'https://play-lh.googleusercontent.com/lUb-D8akcMtF46SvrCnmLiH8-2BpfJB3GEubptM7jBXJZKPCrmw7YZH8WzX7Yt1WoA',
        postContent: 'Jollibee',
        date: 'October 11',
        adsMarket: 'Buy 1 Take 1!',
      ),
    ];
  }
}
