import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'bossing',
          postContent: 'isang libo',
          date: '21 min ago',
          numOfLikes: 1000000000000000000,
        ),
        PostCard(
          userName: 'vic sotto',
          postContent: 'presidente ng pasig',
          date: 'February 31, 2023',
          numOfLikes: 100000000000000,
          hasImage: true,
          postImage: 'assets/images/vic.jpeg',
          avatarImage: 'assets/images/vic.jpeg',
        ),
        PostCard(
          userName: 'Wally Bayola',
          postContent: 'HI',
          date: '45 min ago',
          numOfLikes: 100000000,
        ),
        PostCard(
          userName: 'Vice',
          postContent: 'Laro laro pick',
          date: '31 min ago',
          numOfLikes: 1000000,
        ),
        PostCard(
          userName: 'Malupiton',
          postContent: 'Bossing?',
          date: '46 min ago',
          numOfLikes: 10000,
        ),
        PostCard(
          userName: 'Geybin',
          postContent: 'Hi mam elma',
          date: 'October 11, 2026',
          numOfLikes: 1000000000000000000,
        ),
        PostCard(
          userName: 'Kalo',
          postContent: 'Hi IVAN',
          date: 'October 1, 2026',
          numOfLikes: 1000000000000,
        ),
        PostCard(
          userName: 'Angela Rubante',
          postContent: 'Hi migs<3',
          date: 'October 3, 2026',
          numOfLikes: 1000000,
        ),
        PostCard(
          userName: 'Doggie',
          postContent: 'LALA',
          date: 'November 8, 2026',
          numOfLikes: 10000000000,
        ),
        PostCard(
          userName: 'laptop pacturi',
          postContent: 'SALE KAMI TODAY',
          date: 'November 8, 2026',
          numOfLikes: 10000000000,
        ),
      ],
    );
  }
}
