import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const ChatScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  ChatScreenState createState() => ChatScreenState();
}

class ChatScreenState extends State<ChatScreen> {
  int selectedTab = 0; // 0 for Messages, 1 for Groups
  int _currentIndex = 0; // For bottom navigation bar

  List<ChatItem> get messageItems => [
    ChatItem(
      name: "Abi",
      message: "Iya nanti sm aku",
      time: "12:34 PM",
      avatarAsset: 'assets/kuro.jpeg',
      isOnline: true,
      hasUnreadMessage: true,
    ),
    ChatItem(
      name: "Chika",
      message: "besok meet ya janlup",
      time: "10:20 AM",
      avatarAsset: 'assets/jay.jpg',
      isOnline: false,
      hasUnreadMessage: true,
    ),
    ChatItem(
      name: "gita",
      message: "besok kt meet sama boboiboy",
      time: "09:15 AM",
      avatarAsset: 'assets/botak.jpeg',
      isOnline: true,
      hasUnreadMessage: true,
    ),
    ChatItem(
      name: "Faiha",
      message: "mau pisang ga",
      time: "Yesterday",
      avatarAsset: 'assets/botak.jpeg',
      isOnline: false,
      hasUnreadMessage: true,
    ),
    ChatItem(
      name: "Firas",
      message: "iye",
      time: "Yesterday",
      avatarAsset: 'assets/firas.jpeg',
      isOnline: true,
      hasUnreadMessage: false,
    ),
    ChatItem(
      name: "Rapot",
      message: "mau berapa?",
      time: "Monday",
      avatarAsset: 'assets/rapot.jpeg',
      isOnline: false,
      hasUnreadMessage: true,
    ),
  ];

  List<ChatItem> get groupItems => [
    ChatItem(
      name: "Kelompok 3",
      message: "Chika: eh nanti UInya gua aja",
      time: "11:30 AM",
      avatarAsset: 'assets/rapot.jpeg',
      isOnline: false,
      hasUnreadMessage: true,
    ),
    ChatItem(
      name: "Isac",
      message: "gita: besok jadi ke fm",
      time: "Yesterday",
      avatarAsset: 'assets/botak.jpeg',
      isOnline: false,
      hasUnreadMessage: false,
    ),
  ];

  // Bottom navigation bar pages
  final List<Widget> _pages = [
    const Placeholder(), // Chat page (will be replaced with actual content)
    const Placeholder(), // Search page
    const Placeholder(), // Add page
    const Placeholder(), // Calls page
    const Placeholder(), // Profile page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha(0x10),
                spreadRadius: 1,
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  // Profile Avatar - Manual Asset Path
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[300],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/winter.jpeg',
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _getAvatarColor('Profile'),
                            ),
                            child: Center(
                              child: Text(
                                'P',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Tab buttons
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTab = 0;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: selectedTab == 0 
                                    ? Colors.blue 
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "Messages",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: selectedTab == 0 
                                      ? FontWeight.w500 
                                      : FontWeight.normal,
                                  color: selectedTab == 0 
                                      ? Colors.white 
                                      : Colors.grey[600],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTab = 1;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: selectedTab == 1 
                                    ? Colors.blue 
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "Groups",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: selectedTab == 1 
                                      ? FontWeight.w500 
                                      : FontWeight.normal,
                                  color: selectedTab == 1 
                                      ? Colors.white 
                                      : Colors.grey[600],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Notification bell
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[100],
                    ),
                    child: const Icon(
                      Icons.notifications_none,
                      color: Colors.black87,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: _buildContent(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new chat or group
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Create new chat'),
              duration: Duration(milliseconds: 800),
            ),
          );
        },
        backgroundColor: Colors.blue,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            IconButton(
              icon: Icon(Icons.chat_bubble, 
                  color: _currentIndex == 0 ? Colors.blue : Colors.grey),
              onPressed: () {
                setState(() {
                  _currentIndex = 0;
                });
              },
            ),
            IconButton(
              icon: Icon(Icons.search, 
                  color: _currentIndex == 1 ? Colors.blue : Colors.grey),
              onPressed: () {
                setState(() {
                  _currentIndex = 1;
                });
              },
            ),
            const SizedBox(width: 40), // Space for FAB
            IconButton(
              icon: Icon(Icons.phone, 
                  color: _currentIndex == 3 ? Colors.blue : Colors.grey),
              onPressed: () {
                setState(() {
                  _currentIndex = 3;
                });
              },
            ),
            IconButton(
              icon: Icon(Icons.person, 
                  color: _currentIndex == 4 ? Colors.blue : Colors.grey),
              onPressed: () {
                setState(() {
                  _currentIndex = 4;
                });
              },
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildContent() {
    // If not on the chat tab, show placeholder content
    if (_currentIndex != 0) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getPageIcon(_currentIndex),
              size: 64,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              _getPageTitle(_currentIndex),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _getPageDescription(_currentIndex),
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    List<ChatItem> currentItems = selectedTab == 0 ? messageItems : groupItems;
    
    if (currentItems.isEmpty) {
      return SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              selectedTab == 0 ? Icons.message : Icons.group,
              size: 80,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 20),
            Text(
              selectedTab == 0 ? "No Messages" : "No Groups",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              selectedTab == 0 
                  ? "Your messages will appear here"
                  : "Your groups will appear here",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: currentItems.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: ChatListTile(chatItem: currentItems[index]),
        );
      },
    );
  }

  // Helper methods for bottom navigation pages
  IconData _getPageIcon(int index) {
    switch (index) {
      case 0: return Icons.chat_bubble;
      case 1: return Icons.search;
      case 2: return Icons.add;
      case 3: return Icons.phone;
      case 4: return Icons.person;
      default: return Icons.error;
    }
  }

  String _getPageTitle(int index) {
    switch (index) {
      case 0: return "Chats";
      case 1: return "Search";
      case 2: return "Add";
      case 3: return "Calls";
      case 4: return "Profile";
      default: return "Page";
    }
  }

  String _getPageDescription(int index) {
    switch (index) {
      case 0: return "Your conversations";
      case 1: return "Search for people and messages";
      case 2: return "Create new chat or group";
      case 3: return "Call history and contacts";
      case 4: return "Your profile settings";
      default: return "Page content";
    }
  }

  String _getInitials(String name) {
    List<String> nameParts = name.split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase();
    } else if (nameParts.isNotEmpty) {
      return nameParts[0][0].toUpperCase();
    }
    return 'U';
  }

  Color _getAvatarColor(String name) {
    final colors = [
      const Color(0xFF4CAF50), // Green
      const Color(0xFF2196F3), // Blue
      const Color(0xFF9C27B0), // Purple
      const Color(0xFFFF5722), // Red-Orange
      const Color(0xFF607D8B), // Blue Grey
      const Color(0xFF795548), // Brown
      const Color(0xFF3F51B5), // Indigo
      const Color(0xFF009688), // Teal
    ];
    
    int index = name.hashCode % colors.length;
    return colors[index.abs()];
  }
}

class ChatListTile extends StatelessWidget {
  final ChatItem chatItem;

  const ChatListTile({super.key, required this.chatItem});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          // Navigate to chat screen
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Opening chat with ${chatItem.name}'),
              duration: const Duration(milliseconds: 800),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Avatar with local asset
              Stack(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[300]!, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        chatItem.avatarAsset,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _getAvatarColor(chatItem.name),
                            ),
                            child: Center(
                              child: Text(
                                _getInitials(chatItem.name),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  // Online indicator
                  if (chatItem.isOnline)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              // Chat content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chatItem.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      chatItem.message.isNotEmpty ? chatItem.message : "No messages yet",
                      style: TextStyle(
                        color: chatItem.message.isNotEmpty ? Colors.grey[600] : Colors.grey[400],
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Time and unread indicator
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    chatItem.time,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (chatItem.hasUnreadMessage) ...[
                    const SizedBox(height: 6),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getInitials(String name) {
    List<String> nameParts = name.split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase();
    } else if (nameParts.isNotEmpty) {
      return nameParts[0][0].toUpperCase();
    }
    return 'U';
  }

  Color _getAvatarColor(String name) {
    final colors = [
      const Color(0xFF4CAF50), // Green
      const Color(0xFF2196F3), // Blue
      const Color(0xFF9C27B0), // Purple
      const Color(0xFFFF5722), // Red-Orange
      const Color(0xFF607D8B), // Blue Grey
      const Color(0xFF795548), // Brown
      const Color(0xFF3F51B5), // Indigo
      const Color(0xFF009688), // Teal
    ];
    
    int index = name.hashCode % colors.length;
    return colors[index.abs()];
  }
}

class ChatItem {
  final String name;
  final String message;
  final String time;
  final String avatarAsset;
  final bool isOnline;
  final bool hasUnreadMessage;

  ChatItem({
    required this.name,
    required this.message,
    required this.time,
    required this.avatarAsset,
    required this.isOnline,
    required this.hasUnreadMessage,
  });
}