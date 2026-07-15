import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: buildFeed(),
    );
  }

  // Enhancement 1
  List<Widget> buildFeed() {
    List<Widget> feed = [];

    List<Widget> posts = [
      PostCard(
        userName: 'Juliana Marie Ellado',
        postContent: 'Hellooo, be happy',
        numOfLikes: 100,
        date: 'July 7',
        imageUrl:
            'https://m.media-amazon.com/images/M/MV5BMjQ0MzQxNDU1OV5BMl5BanBnXkFtZTgwNTgyODQ3NzE@._V1_.jpg',
        profileImageUrl:
            'https://static.wikia.nocookie.net/princessdisney/images/c/c3/Snow_White.JPG/revision/latest/thumbnail/width/360/height/360?cb=20130427060723',
      ),
      PostCard(
        userName: 'Jennie Kim',
        postContent: 'Kicking off the Deadline World Tour!',
        numOfLikes: 25000,
        date: 'November 23',
        imageUrl: 'https://preview.redd.it/250526-full-tour-dates-deadline-world-tour-v0-zr55dgjku83f1.jpeg?width=640&crop=smart&auto=webp&s=7a020a8fcfa6454cd163e020963103705da2c0c5',
        profileImageUrl: 'https://i.mydramalist.com/LwQ5Ny_5c.jpg',
      ),
      PostCard(
        userName: 'Mulan',
        postContent: 'It is amazing!',
        numOfLikes: 45,
        date: 'December 5',
        imageUrl: '',
        profileImageUrl:
            'https://hips.hearstapps.com/cosmouk.cdnds.net/15/14/nrm_1427787758-mulan.jpg?crop=1xw:1.0xh;center,top&resize=640:*',
      ),
      PostCard(
        userName: 'Girls Generation',
        postContent: 'Look at this amazing view!',
        numOfLikes: 12,
        date: 'June 6',
        imageUrl: 'https://static.wikia.nocookie.net/snsd/images/7/72/Girlsgenerationprofile.png/revision/latest?cb=20120409200252',
        profileImageUrl: 'https://mir-s3-cdn-cf.behance.net/project_modules/max_1200_webp/38c622153191947.63b6fd5326e45.png',
      ),
      PostCard(
        userName: 'Kwon Yuri',
        postContent: 'Coffee is life',
        numOfLikes: 88,
        date: 'December 7',
        profileImageUrl: 'https://i.pinimg.com/736x/e1/28/4a/e1284a9bc659b5f7c288ce815ccee223.jpg',
      ),
      PostCard(
        userName: 'Rosie Anne',
        postContent: 'This is the best day!',
        numOfLikes: 1002,
        date: 'December 2',
        profileImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjnKt1qivojilFi4rvDu72fggb-Ip2b7Swmg&s',
      ),
    ];

    //3 advertisment
    for (int i = 0; i < posts.length; i++) {
      feed.add(posts[i]);
      if (i < 3) {
        feed.add(const AdvertisementSection());
      }
    }

    return feed;
  }
}

// Enhancement 2 
class AdvertisementSection extends StatelessWidget {
  const AdvertisementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "Advertisement / Promotion",
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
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
