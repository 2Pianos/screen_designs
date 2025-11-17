import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/widgets/story_avatar.dart';
import 'package:screen_designs/instagram_page/widgets/user_story_avatar.dart';

class StoriesRow extends StatelessWidget {
  const StoriesRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            UserStoryAvatar(imageUrl: 'https://picsum.photos/seed/picsum/200'),

            StoryAvatar(
              username: 'serhatplt1033',
              imageUrl: 'https://picsum.photos/200',
            ),
            StoryAvatar(
              username: 'hardwareandro',
              imageUrl: 'https://picsum.photos/200',
            ),
            StoryAvatar(
              username: 'derinaltndss',
              imageUrl: 'https://www.youtube.com',
            ),
            StoryAvatar(username: 'enes._.dgn'),
          ],
        ),
      ),
    );
  }
}
