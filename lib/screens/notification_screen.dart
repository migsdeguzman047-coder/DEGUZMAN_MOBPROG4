import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deguzman/widgets/custom_text.dart';

class MyWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          Icon(Icons.person),
          SizedBox(width: ScreenUtil().setSp(10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
              CustomText(
                text: 'Post: $post',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ),
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        NotificationWidget(
          name: 'Migs',
          post: 'Hello World!',
          description: 'hehe.',
        ), // NotificationWidge
        Divider(),
        NotificationWidget(name: 'joey', post: 'paalam', description: ''),
        Divider(),
        NotificationWidget(name: 'DOGGIE', post: 'LALA', description: ''),
        Divider(),
        NotificationWidget(
          name: 'Bossing',
          post: 'isang libo',
          description: '',
        ),
        Divider(),
        NotificationWidget(name: 'jay', post: 'salamat', description: ''),
        Divider(),
        NotificationWidget(name: 'KITTY', post: 'MEOW', description: ''),
        Divider(),
        NotificationWidget(name: 'BUNNY', post: 'HOPS', description: ''),
        Divider(),
        NotificationWidget(name: 'PANDA', post: 'BAMBOO', description: ''),
        Divider(),
        NotificationWidget(name: 'FOX', post: 'YIP', description: ''),
        Divider(),
        NotificationWidget(name: 'BEAR', post: 'GROWL', description: ''),
        Divider(),
        NotificationWidget(name: 'LION', post: 'ROAR', description: ''),
        Divider(),
        NotificationWidget(name: 'TIGER', post: 'SNARL', description: ''),
        Divider(),
        NotificationWidget(name: 'WOLF', post: 'HOWL', description: ''),
        Divider(),
        NotificationWidget(name: 'ELEPHANT', post: 'TRUMPET', description: ''),
        Divider(),
        NotificationWidget(
          name: 'MONKEY',
          post: 'OOH OOH AAH AAH',
          description: '',
        ),
        Divider(),
        NotificationWidget(name: 'GIRAFFE', post: 'MUNCH', description: ''),
        Divider(),
        NotificationWidget(name: 'ZEBRA', post: 'NEIGH', description: ''),
        Divider(),
        NotificationWidget(name: 'KANGAROO', post: 'BOING', description: ''),
        Divider(),
        NotificationWidget(name: 'HIPPO', post: 'GRUNT', description: ''),
        Divider(),
        NotificationWidget(name: 'RHINO', post: 'SNORT', description: ''),
        Divider(),
        NotificationWidget(name: 'SQUIRREL', post: 'CHITTER', description: ''),
      ],
    ); // Column// Container
  }
}
