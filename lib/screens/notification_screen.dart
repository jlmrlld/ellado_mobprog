import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  // MANUAL NOTIFICATION DATA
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
    {
      'name': 'Carla Mendoza',
      'post': 'Vacation 2025',
      'description': 'commented on your post.',
      'date': '2 days ago',
      'likes': 8,
    },
    {
      'name': 'Mariah Queen',
      'post': 'commented on your post',
      'description': 'Christmas 2025',
      'date': '2 days ago',
      'likes': 8,
    },
    {
      'name': 'Nadine Lustre',
      'post': 'commented on your post',
      'description': 'Running',
      'date': '5 days ago',
      'likes': 20,
    },
    {
      'name': 'JL',
      'post': 'Liked youe=r post',
      'description': 'New Years eve',
      'date': '6 days ago',
      'likes': 100,
    },
    {
      'name': 'Nicolete Vergara',
      'post': 'Liked your post',
      'description': 'Taiwan Dump',
      'date': '3 days ago',
      'likes': 183,
    },
    {
      'name': 'Jana Marie',
      'post': 'commented on your post',
      'description': 'Concert 2025',
      'date': '2 days ago',
      'likes': 6,
    },
    {
      'name': 'Jhoanna Lim',
      'post': 'Liked your post',
      'description': 'Shanghai Trip',
      'date': '2 days ago',
      'likes': 100,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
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
              const Divider(height: 1),
            ],
          );
        },
      ),
    );
  }
}