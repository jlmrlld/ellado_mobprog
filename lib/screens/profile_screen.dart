import 'package:ellado_mogprog/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../widgets/custom_font.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_dialogs.dart'; 
import '../providers/user_provider.dart';

import 'package:cached_network_image/cached_network_image.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        // Photo 1
        GestureDetector(
          onTap: () => customShowImageDialog(context,
              imageUrl:
                  'https://static.shanghaidisneyresort.com/tridion/prod/en/system/images/shdr-att-enchanted-storybook-castle-hero-new_tcm1871-114800.jpg'),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl:
                  'https://static.shanghaidisneyresort.com/tridion/prod/en/system/images/shdr-att-enchanted-storybook-castle-hero-new_tcm1871-114800.jpg',
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image),
            ),
          ),
        ),

        // Photo 2
        GestureDetector(
          onTap: () => customShowImageDialog(context,
              imageUrl:
                  'https://s-light.tiket.photos/t/01E25EBZS3W0FY9GTG6C42E1SE/rsfit19201280gsm/events/2021/09/30/c2499dc3-ee3e-45d9-a211-c07c0485c60f-1632973772362-1731367f013c25a56feef5d8c58bde18.jpg'),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl:
                  'https://s-light.tiket.photos/t/01E25EBZS3W0FY9GTG6C42E1SE/rsfit19201280gsm/events/2021/09/30/c2499dc3-ee3e-45d9-a211-c07c0485c60f-1632973772362-1731367f013c25a56feef5d8c58bde18.jpg',
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image),
            ),
          ),
        ),

        // Photo 3
        GestureDetector(
          onTap: () => customShowImageDialog(context,
              imageUrl:
                  'https://afar.brightspotcdn.com/dims4/default/be8e2a6/2147483647/strip/true/crop/3000x1592+0+213/resize/1440x764!/quality/90/?url=https%3A%2F%2Fk3-prod-afar-media.s3.us-west-2.amazonaws.com%2Fbrightspot%2F1f%2F58%2F349510d34220a70218ec7bb92600%2Ftravelguides-beijing-meiqianbao-shutterstock.jpg'),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl:
                  'https://afar.brightspotcdn.com/dims4/default/be8e2a6/2147483647/strip/true/crop/3000x1592+0+213/resize/1440x764!/quality/90/?url=https%3A%2F%2Fk3-prod-afar-media.s3.us-west-2.amazonaws.com%2Fbrightspot%2F1f%2F58%2F349510d34220a70218ec7bb92600%2Ftravelguides-beijing-meiqianbao-shutterstock.jpg',
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image),
            ),
          ),
        ),

        // Photo 4
        GestureDetector(
          onTap: () => customShowImageDialog(context,
              imageUrl:
                  'https://www.civitatis.com/blog/wp-content/uploads/2024/08/shutterstock_2345265717-1280x854.jpg'),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl:
                  'https://www.civitatis.com/blog/wp-content/uploads/2024/08/shutterstock_2345265717-1280x854.jpg',
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image),
            ),
          ),
        ),

        // Photo 5
        GestureDetector(
          onTap: () => customShowImageDialog(context,
              imageUrl:
                  'https://discovery.s14-host.com/media/1284/conversions/c4dmDEEOT4k2h841rHkc0drkb1748B-metaMjcuanBn--blog_show.jpg'),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl:
                  'https://discovery.s14-host.com/media/1284/conversions/c4dmDEEOT4k2h841rHkc0drkb1748B-metaMjcuanBn--blog_show.jpg',
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image),
            ),
          ),
        ),

        // Photo 6
        GestureDetector(
          onTap: () => customShowImageDialog(context,
              imageUrl:
                  'https://www.baconismagic.ca/wp-content/uploads/2024/11/santa-Fe-Beach.jpg'),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl:
                  'https://www.baconismagic.ca/wp-content/uploads/2024/11/santa-Fe-Beach.jpg',
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Enhancement 3
    final dynamicName = context.watch<UserProvider>().userName;

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: Column(
              children: [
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
                          color: Colors.grey[300],
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.broken_image, size: 80),
                      ),
                    ),
                    Positioned(
                      bottom: -50,
                      left: ScreenUtil().setWidth(20),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipOval(
                            child: CachedNetworkImage(
                              imageUrl:
                                  'https://thumbs.dreamstime.com/z/watercolor-winnie-pooh-floral-bouquets-405094895.jpg?ct=jpeg',
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => SizedBox(
                                width: 100,
                                height: 100,
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.person, size: 50),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.grey,
                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 55),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(28),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Enhancement 3
                      CustomFont(
                        text: dynamicName,
                        fontWeight: FontWeight.bold,
                        fontSize: ScreenUtil().setSp(20),
                        color: Colors.black,
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          CustomFont(
                            text: '30M',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          SizedBox(width: 10),
                          CustomFont(
                            text: 'followers',
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 5),
                          Icon(Icons.circle, size: 5, color: Colors.grey),
                          SizedBox(width: 5),
                          CustomFont(
                            text: '150',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          SizedBox(width: 10),
                          CustomFont(
                            text: 'following',
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          CustomButton(buttonName: 'Follow', onPressed: () {}),
                          SizedBox(width: 10),
                          CustomButton(
                            buttonName: 'Message',
                            onPressed: () {},
                            buttonType: 'outlined',
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
                // TAB BAR
                TabBar(
                  controller: _tabController,
                  indicatorColor: FB_DARK_PRIMARY,
                  tabs: [
                    Tab(
                      child: CustomFont(
                        text: 'Posts',
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'About',
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'Photos',
                        fontSize: 15,
                        color: Colors.black,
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
            // Posts Tab
            ListView(
              padding: EdgeInsets.zero,
              children: [
                PostCard(
                  userName: dynamicName,
                  postContent: 'A beautiful night',
                  numOfLikes: 36,
                  date: 'December 1, 2025',
                  imageUrl:
                      'https://i.ytimg.com/vi/cBMdODJ4kng/maxresdefault.jpg',
                  profileImageUrl:
                      'https://thumbs.dreamstime.com/z/watercolor-winnie-pooh-floral-bouquets-405094895.jpg?ct=jpeg',
                ),
                PostCard(
                  userName: dynamicName,
                  postContent: 'Hello',
                  numOfLikes: 13,
                  date: 'December 1, 2016',
                  profileImageUrl:
                      'https://thumbs.dreamstime.com/z/watercolor-winnie-pooh-floral-bouquets-405094895.jpg?ct=jpeg',
                ),
              ],
            ),

            // About Tab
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

            // Photos Tab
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: FB_DARK_PRIMARY),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: title,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                SizedBox(height: 5),
                CustomFont(text: content, fontSize: 14, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }
}