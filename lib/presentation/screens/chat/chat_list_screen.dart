import 'package:flutter/material.dart';
import '../../../data/datasources/mock_data_source.dart';
import '../../../domain/entities/message.dart';
import '../../../domain/entities/user.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final MockDataSource _dataSource = MockDataSource();
  List<ChatPreview> _chats = [];

  @override
  void initState() {
    super.initState();
    _loadChats();
  }

  void _loadChats() {
    // Mock chat data - in a real app, this would come from a chat service
    final users = _dataSource.getAllUsers();
    final currentUserId = 'user1'; // Mock current user ID
    
    setState(() {
      _chats = users
          .where((user) => user.id != currentUserId)
          .take(8) // Limit to 8 chats for demo
          .map((user) => ChatPreview(
                user: user,
                lastMessage: _generateMockMessage(user),
                timestamp: DateTime.now().subtract(
                  Duration(minutes: users.indexOf(user) * 15),
                ),
                unreadCount: users.indexOf(user) % 3 == 0 ? users.indexOf(user) % 5 : 0,
              ))
          .toList();
      
      // Sort by timestamp (most recent first)
      _chats.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    });
  }

  String _generateMockMessage(User user) {
    final messages = [
      'Hey! Are you still up for the hike tomorrow?',
      'Thanks for organizing the trip, it was amazing!',
      'What time should we meet at the trailhead?',
      'I\'m running a few minutes late, be there soon!',
      'Great meeting you today! Let\'s plan another adventure.',
      'Do you have any gear recommendations for beginners?',
      'The weather looks perfect for our outdoor activity!',
      'I loved the photos from our last trip!',
    ];
    return messages[user.hashCode % messages.length];
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d';
    } else {
      return '${timestamp.month}/${timestamp.day}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Messages',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Search coming soon!'),
                ),
              );
            },
          ),
        ],
      ),
      body: _chats.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No messages yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Start a conversation with someone from the community',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: () async {
                _loadChats();
              },
              child: ListView.builder(
                itemCount: _chats.length,
                itemBuilder: (context, index) {
                  final chat = _chats[index];
                  return ChatListTile(
                    chat: chat,
                    onTap: () {
                      // TODO: Navigate to chat screen
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Opening chat with ${chat.user.name}'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
    );
  }
}

class ChatPreview {
  final User user;
  final String lastMessage;
  final DateTime timestamp;
  final int unreadCount;

  ChatPreview({
    required this.user,
    required this.lastMessage,
    required this.timestamp,
    required this.unreadCount,
  });
}

class ChatListTile extends StatelessWidget {
  final ChatPreview chat;
  final VoidCallback onTap;

  const ChatListTile({
    super.key,
    required this.chat,
    required this.onTap,
  });

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d';
    } else {
      return '${timestamp.month}/${timestamp.day}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: chat.user.profilePhotoUrl != null
                ? NetworkImage(chat.user.profilePhotoUrl!)
                : null,
            child: chat.user.profilePhotoUrl == null
                ? Text(
                    chat.user.name.substring(0, 1).toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  )
                : null,
          ),
          // Online indicator (mock)
          if (chat.user.id.hashCode % 3 == 0)
            Positioned(
              right: 2,
              bottom: 2,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              chat.user.name,
              style: TextStyle(
                fontWeight: chat.unreadCount > 0 
                    ? FontWeight.bold 
                    : FontWeight.w500,
                fontSize: 16,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            _formatTimestamp(chat.timestamp),
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
      subtitle: Row(
        children: [
          Expanded(
            child: Text(
              chat.lastMessage,
              style: TextStyle(
                color: chat.unreadCount > 0 
                    ? Colors.black87 
                    : Colors.grey[600],
                fontWeight: chat.unreadCount > 0 
                    ? FontWeight.w500 
                    : FontWeight.normal,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (chat.unreadCount > 0)
            Container(
              margin: const EdgeInsets.only(left: 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      onTap: onTap,
    );
  }
}