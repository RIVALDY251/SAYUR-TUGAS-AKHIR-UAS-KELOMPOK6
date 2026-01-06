import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class MessageItem {
  final int id;
  final String name;
  final String message;
  final String timeAgo;
  final bool read;
  final String? imageName; // file name under assets/images/

  const MessageItem({
    required this.id,
    required this.name,
    required this.message,
    required this.timeAgo,
    this.read = false,
    this.imageName,
  });
}

class MessagesListScreen extends StatelessWidget {
  final List<MessageItem> items;

  const MessagesListScreen({super.key, this.items = const []});

  // Sample placeholder data (you can pass your own list to the constructor).
  static const List<MessageItem> sample = [
    MessageItem(id: 2, name: 'Sam Verdinand', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: true, imageName: 'avatar_sam.png'),
    MessageItem(id: 3, name: 'Freddie Ronan', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: false, imageName: 'avatar_freddie.png'),
    MessageItem(id: 4, name: 'Ethan Jacoby', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: true, imageName: 'avatar_ethan.png'),
    MessageItem(id: 5, name: 'Alfie Mason', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: false, imageName: 'avatar_alfie.png'),
    MessageItem(id: 6, name: 'Archie Parker', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: true, imageName: 'avatar_archie.png'),
    MessageItem(id: 7, name: 'Isaac Banford', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: false, imageName: 'avatar_isaac.png'),
    MessageItem(id: 8, name: 'Henry Hunter', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: true, imageName: 'avatar_henry.png'),
    MessageItem(id: 9, name: 'Harry Parker', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: false, imageName: 'avatar_harry.png'),
    MessageItem(id: 10, name: 'George Carson', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: true, imageName: 'avatar_george.png'),
    MessageItem(id: 11, name: 'Sam Verdinand', message: '..OK. Lorem ipsum dolor sect', timeAgo: '2m ago', read: true, imageName: 'avatar_sam.png'),
  ];

  @override
  Widget build(BuildContext context) {
    final data = items.isEmpty ? sample : items;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.only(left: 12.0),
          child: Icon(Icons.person_outline, color: Colors.black87),
        ),
        title: const Text('Daftar Pesan', style: TextStyle(color: Colors.black87)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: data.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = data[index];
          return _MessageRow(item: item);
        },
      ),
    );
  }
}

class _MessageRow extends StatelessWidget {
  final MessageItem item;

  const _MessageRow({required this.item});

  Widget _buildAvatar(BuildContext context) {
    if (item.imageName != null && item.imageName!.isNotEmpty) {
      // Try assets/images first, then fallback to assets/sayur, finally show default icon
      return GestureDetector(
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
        },
        child: CircleAvatar(
          radius: 22,
          backgroundColor: Colors.grey[200],
          child: ClipOval(
            child: Image.asset(
              'assets/images/${item.imageName}',
              width: 44,
              height: 44,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  'assets/sayur/${item.imageName}',
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: const Icon(Icons.person, color: Colors.grey),
                    );
                  },
                );
              },
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
      },
      child: CircleAvatar(
        radius: 22,
        backgroundColor: Colors.grey[200],
        child: const Icon(Icons.person, color: Colors.grey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => ChatScreen(name: item.name, imageName: item.imageName, receiverId: item.id)));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // status indicator
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: Icon(
                item.read ? Icons.check_circle : Icons.access_time,
                color: item.read ? AppColors.primary : Colors.grey,
                size: 18,
              ),
            ),

            // message text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF111827)),
                        ),
                      ),
                      Text(item.timeAgo, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.message,
                    style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // avatar on right
            _buildAvatar(context),
          ],
        ),
      ),
    );
  }
}
