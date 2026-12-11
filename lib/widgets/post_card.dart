import 'package:material_ui/material_ui.dart';

import '../screens/detail_screen.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.avatarImage = '',
    this.hasImage = false,
    this.postImage = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;
  final bool hasImage;
  final String postImage;

  // Enhancement 1: bubukas ang DetailScreen kapag pinindot ang card
  void _openDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes,
          imageUrl: hasImage ? postImage : '',
          profileImageUrl: avatarImage,
        ),
      ),
    );
  }

  // Image na kayang asset o network, may fallback
  Widget _buildImage(
    String path, {
    double? width,
    double? height,
    IconData icon = Icons.image,
  }) {
    final String value = path.trim();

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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      // Material + InkWell para makita ang ripple effect
      child: Material(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _openDetail(context),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: _buildImage(
                        avatarImage,
                        width: 40,
                        height: 40,
                        icon: Icons.person,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            date,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz),
                  ],
                ),
                const SizedBox(height: 10),
                Text(postContent),
                if (hasImage) ...[
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: _buildImage(
                      postImage,
                      width: double.infinity,
                      height: 200,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.thumb_up,
                          size: 18,
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 4),
                        Text('$numOfLikes'),
                      ],
                    ),
                    const Row(
                      children: [
                        Icon(Icons.comment_outlined, size: 18),
                        SizedBox(width: 4),
                        Text('Comment'),
                      ],
                    ),
                    const Row(
                      children: [
                        Icon(Icons.share_outlined, size: 18),
                        SizedBox(width: 4),
                        Text('Share'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
