import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // ENHANCEMENT 1: pangalan mo
  static const String _name = 'Chryst Andrei De Guzman';

  // ENHANCEMENT 2: followers at following
  static const String _followers = '1.2K';
  static const String _following = '250';

  // Asset o network, parehong gagana. Fallback kapag empty o sira.
  static const String _avatar = 'assets/images/me.jpg';
  static const String _cover = 'assets/images/lab.ones.jpg';

  // ENHANCEMENT 5: photos para sa GridView
  final List<String> _photoList = const [
    'assets/images/photo1.jpg',
    'assets/images/photo2.jpg',
    'https://picsum.photos/seed/photo3/300/300',
    'https://picsum.photos/seed/photo4/300/300',
    'https://picsum.photos/seed/photo5/300/300',
    'https://picsum.photos/seed/photo6/300/300',
  ];

  // Image na kayang asset o network, may fallback
  Widget _buildImage(
    String? path, {
    double? width,
    double? height,
    IconData icon = Icons.image,
  }) {
    final String value = path?.trim() ?? '';

    Widget fallback() => Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: Icon(icon, color: Colors.grey[600]),
    );

    if (value.isEmpty) return fallback();

    if (value.startsWith('http')) {
      return Image.network(
        value,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback(),
      );
    }

    return Image.asset(
      value,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => fallback(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double avatarRadius = ScreenUtil().setWidth(50);

    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cover photo + profile picture
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: _buildImage(_cover, height: 200),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipOval(
                          child: _buildImage(
                            _avatar,
                            width: avatarRadius * 2,
                            height: avatarRadius * 2,
                            icon: Icons.person,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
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
              SizedBox(height: ScreenUtil().setHeight(55)),

              // Name, followers/following, buttons
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _name,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          buttonType: 'elevated',
                          onPressed: () {},
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),

              // Tabs: Posts | About | Photos
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ENHANCEMENT 3: reuse PostCard (dating newsfeed_card)
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: _name,
          postContent: 'Excited to learn Flutter widgets today !',
          date: 'Today at 10:30 AM',
          numOfLikes: 120,
          avatarImage: _avatar,
        ),
        PostCard(
          userName: _name,
          postContent: 'LABYU ALL.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 85,
          avatarImage: _avatar,
        ),
        PostCard(
          userName: _name,
          postContent: 'weng weng weng.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 95,
          avatarImage: _avatar,
        ),
      ],
    );
  }

  // ENHANCEMENT 4: About tab (palitan ng totoong info mo)
  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Education',
          post: 'National University',
          description: '3rd Year / INF 244',
          avatarImage: _avatar,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Basketball, Video Games, Coding',
          description: 'Things I enjoy doing',
          avatarImage: _avatar,
        ),
      ],
    );
  }

  // ENHANCEMENT 5: GridView para sa Photos tab
  Widget _photos() {
    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: _photoList.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: _buildImage(_photoList[index]),
        );
      },
    );
  }
}
