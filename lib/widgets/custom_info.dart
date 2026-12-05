import 'package:material_ui/material_ui.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage;

  Widget _avatar() {
    const double size = 45;
    final String path = avatarImage.trim();

    Widget fallback() => Container(
      width: size,
      height: size,
      color: Colors.grey[300],
      child: Icon(Icons.person, color: Colors.grey[600]),
    );

    Widget image;
    if (path.isEmpty) {
      image = fallback();
    } else if (path.startsWith('http')) {
      image = Image.network(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback(),
      );
    } else {
      image = Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback(),
      );
    }
    return ClipOval(child: image);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _avatar(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(post, style: const TextStyle(fontSize: 13)),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
