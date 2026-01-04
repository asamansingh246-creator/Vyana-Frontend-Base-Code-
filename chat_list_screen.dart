import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vyana_frontend/models/chat_model.dart';
import 'package:vyana_frontend/widgets/custom_app_bar.dart';
// Note: Adjusted path to match your root utils folder
import 'package:vyana_frontend/utils/app_colors.dart';

// Chat List Screen with Business/Personal Tabs
class ChatListScreen extends StatefulWidget {
  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Chats'),
      body: Column(
        children: [
          // AI Assistant
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                Color(0xFF6D28D9),
                Color(0xFF14B8A6)
              ]), // Purple to Teal
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(Icons.smart_toy, color: Colors.white, size: 24),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI Assistant',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      Text('Ask me anything',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
              ],
            ),
          ),

          // Tab Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6D28D9).withOpacity(0.1),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF6D28D9), // Royal Purple
                    Color(0xFFEC4899), // Hot Pink
                  ],
                ),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: const Color(0xFF6D28D9), // Royal Purple
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: 'Personal'),
                Tab(text: 'Business'),
              ],
            ),
          ),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Personal Chats
                _ChatListView(
                  chats: _getPersonalChats(),
                  emptyMessage: 'No personal chats yet',
                ),

                // Business/Student Chats
                _ChatListView(
                  chats: _getBusinessChats(),
                  emptyMessage: 'No business chats yet',
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [
              Color(0xFFEC4899), // Hot Pink
              Color(0xFF14B8A6), // Teal
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFEC4899).withOpacity(0.4),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('New chat functionality - Demo mode')),
            );
          },
          child: const Icon(Icons.chat, color: Colors.white),
        ),
      ),
    );
  }

  List<ChatModel> _getPersonalChats() {
    return [
      ChatModel(
        id: '1',
        name: 'Aman',
        section: 'Personal',
        lastMessage: 'Hey, how are you?',
        time: '12:30 PM',
        unread: 2,
        online: true,
      ),
      ChatModel(
        id: '2',
        name: 'Family',
        section: 'Personal',
        lastMessage: 'See you at dinner',
        time: '09:15 AM',
        unread: 0,
        online: true,
      ),
      ChatModel(
        id: '3',
        name: 'Sarah Wilson',
        section: 'Personal',
        lastMessage: 'See you tomorrow 👋',
        time: '1:15 PM',
        unread: 0,
        online: true,
      ),
      ChatModel(
        id: '4',
        name: 'Mike Chen',
        section: 'Personal',
        lastMessage: 'Thanks for the notes!',
        time: '2:30 PM',
        unread: 0,
        online: false,
      ),
      ChatModel(
        id: '5',
        name: 'Emma Davis',
        section: 'Personal',
        lastMessage: 'Happy birthday! 🎉',
        time: 'Monday',
        unread: 0,
        online: true,
      )
    ];
  }

  List<ChatModel> _getBusinessChats() {
    return [
      ChatModel(
          id: '6',
          name: 'Office Team',
          section: 'Business',
          lastMessage: 'Meeting at 3 PM',
          time: 'Yesterday',
          unread: 1,
          online: false,
          isGroup: true),
      ChatModel(
          id: '7',
          name: 'College Friends',
          section: 'Business',
          lastMessage: 'Rahul: Party tonight!',
          time: '2 hours ago',
          unread: 3,
          online: false,
          isGroup: true),
      ChatModel(
          id: '8',
          name: 'Marketing Team',
          section: 'Business',
          lastMessage: 'Campaign results are in!',
          time: '4:20 PM',
          unread: 5,
          online: false,
          isGroup: true),
      ChatModel(
          id: '9',
          name: 'Dev Team',
          section: 'Business',
          lastMessage: 'Sprint planning at 2 PM',
          time: '3:10 PM',
          unread: 12,
          online: false,
          isGroup: true),
      ChatModel(
          id: '10',
          name: 'Student Council',
          section: 'Business',
          lastMessage: 'Event updates needed',
          time: '2:45 PM',
          unread: 3,
          online: false,
          isGroup: true),
    ];
  }
}

class _ChatListView extends StatelessWidget {
  final List<ChatModel> chats;
  final String emptyMessage;

  const _ChatListView({
    required this.chats,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (chats.isEmpty) {
      return Center(
        child: Text(
          emptyMessage,
          style: const TextStyle(
            color: Color(0xFF6D28D9), // Royal Purple
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return _ChatTile(chat: chat);
      },
    );
  }
}

class _ChatTile extends StatelessWidget {
  final ChatModel chat;

  const _ChatTile({required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(
              chatName: chat.name,
              isBusinessChat:
                  chat.isGroup, // Pass true for business/group chats
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6D28D9).withOpacity(0.08),
              blurRadius: 12,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            // Profile picture
            Stack(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: chat.isGroup
                          ? [
                              const Color(0xFF14B8A6), // Teal for groups
                              const Color(0xFF0891B2), // Darker Teal
                            ]
                          : [
                              const Color(
                                  0xFF6D28D9), // Royal Purple for individuals
                              const Color(0xFFEC4899), // Hot Pink
                            ],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    chat.isGroup ? Icons.group : Icons.person,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                if (chat.online && !chat.isGroup)
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFF14B8A6), // Teal
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 15),

            // Chat info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1F2937), // Dark Gray
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        chat.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: chat.unread > 0
                              ? const Color(0xFFEC4899) // Hot Pink
                              : const Color(0xFF6B7280), // Medium Gray
                          fontWeight: chat.unread > 0
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: chat.unread > 0
                                ? const Color(0xFF374151) // Dark Gray
                                : const Color(0xFF9CA3AF), // Light Gray
                            fontWeight: chat.unread > 0
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (chat.unread > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFEC4899), // Hot Pink
                                Color(0xFF14B8A6), // Teal
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFEC4899).withOpacity(0.3),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Text(
                            chat.unread.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ... rest of your ChatScreen code remains the same ...
// Enhanced Chat Screen with Advanced Features
class ChatScreen extends StatefulWidget {
  final String chatName;
  final bool isBusinessChat;

  const ChatScreen(
      {Key? key, required this.chatName, this.isBusinessChat = false})
      : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  late AnimationController _animationController;
  bool _showQuickActions = false;
  bool _isRecording = false;
  bool _isSecretChat = false;
  bool _isTemporaryChat = false;

  List<Map<String, dynamic>> messages = [
    {
      'text': 'Hi! How are you doing?',
      'isMe': false,
      'time': '10:30 AM',
      'type': 'text'
    },
    {
      'text': 'I\'m good! Thanks for asking 😊',
      'isMe': true,
      'time': '10:32 AM',
      'type': 'text'
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildEnhancedAppBar(),
      backgroundColor: Color(0xFFF3E8FF),
      body: Column(
        children: [
          // Chat Type Indicator
          if (_isSecretChat || _isTemporaryChat) _buildChatTypeIndicator(),

          // Messages Area
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return _buildMessage(messages[index]);
              },
            ),
          ),

          // Quick Actions Panel
          if (_showQuickActions) _buildQuickActionsPanel(),

          // Input Area
          _buildEnhancedInputArea(),
        ],
      ),
    );
  }

  // Replace this method in your ChatScreen class
  PreferredSizeWidget _buildEnhancedAppBar() {
    return AppBar(
      backgroundColor: Color(0xFF6D28D9),
      iconTheme: IconThemeData(color: Colors.white),
      title: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFEC4899), Color(0xFF14B8A6)],
              ),
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.transparent,
              child: Icon(Icons.person, color: Colors.white, size: 18),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chatName,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  _isSecretChat
                      ? '🔒 Secret Chat'
                      : _isTemporaryChat
                          ? '⏱️ Temporary Chat'
                          : 'online',
                  style: TextStyle(
                    color: _isSecretChat
                        ? Color(0xFFEC4899)
                        : _isTemporaryChat
                            ? Color(0xFF14B8A6)
                            : Color(0xFF14B8A6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        if (widget.isBusinessChat)
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, color: Colors.white),
            onSelected: _handleChatTypeSelection,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'temporary',
                child: Row(
                  children: [
                    Icon(Icons.timer, color: Color(0xFF14B8A6)),
                    SizedBox(width: 8),
                    Text('Enable Temporary Chat'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'secret',
                child: Row(
                  children: [
                    Icon(Icons.security, color: Color(0xFFEC4899)),
                    SizedBox(width: 8),
                    Text('Enable Secret Chat'),
                  ],
                ),
              ),
            ],
          )
        else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                  icon: Icon(Icons.videocam),
                  onPressed: () => _showFeatureDemo('Video Call')),
              IconButton(
                  icon: Icon(Icons.call),
                  onPressed: () => _showFeatureDemo('Voice Call')),
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert, color: Colors.white),
                onSelected: _handleChatOptions,
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'secret', child: Text('🔒 Secret Chat')),
                  PopupMenuItem(
                      value: 'vault', child: Text('🗄️ Access Vault')),
                  PopupMenuItem(value: 'lock', child: Text('🔐 Lock Chat')),
                  PopupMenuItem(
                      value: 'disappearing',
                      child: Text('⏰ Disappearing Messages')),
                ],
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildChatTypeIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: _isSecretChat
          ? Color(0xFFEC4899).withOpacity(0.1)
          : Color(0xFF14B8A6).withOpacity(0.1),
      child: Row(
        children: [
          Icon(
            _isSecretChat ? Icons.security : Icons.timer,
            color: _isSecretChat ? Color(0xFFEC4899) : Color(0xFF14B8A6),
            size: 16,
          ),
          SizedBox(width: 8),
          Text(
            _isSecretChat
                ? '🔒 Secret Chat Active - Messages auto-delete in 24 hours'
                : '⏱️ Temporary Chat - Session will expire in 1 hour',
            style: TextStyle(
              color: _isSecretChat ? Color(0xFFEC4899) : Color(0xFF14B8A6),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(Map<String, dynamic> message) {
    return Align(
      alignment: message['isMe'] ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message['isMe']
              ? (_isSecretChat ? Color(0xFFEC4899) : Color(0xFF6D28D9))
              : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: _isSecretChat && message['isMe']
              ? Border.all(color: Colors.red.withOpacity(0.3), width: 1)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: _buildMessageContent(message),
      ),
    );
  }

  Widget _buildMessageContent(Map<String, dynamic> message) {
    switch (message['type']) {
      case 'audio':
        return _buildAudioMessage(message);
      case 'location':
        return _buildLocationMessage(message);
      case 'file':
        return _buildFileMessage(message);
      case 'poll':
        return _buildPollMessage(message);
      case 'reminder':
        return _buildReminderMessage(message);
      default:
        return Text(
          message['text'],
          style: TextStyle(
            color: message['isMe'] ? Colors.white : Colors.black,
          ),
        );
    }
  }

  Widget _buildAudioMessage(Map<String, dynamic> message) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.play_arrow,
            color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
        SizedBox(width: 8),
        Text(
          '🎵 Audio message (0:${message['duration'] ?? '15'})',
          style:
              TextStyle(color: message['isMe'] ? Colors.white : Colors.black),
        ),
      ],
    );
  }

  Widget _buildLocationMessage(Map<String, dynamic> message) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.location_on,
                color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
            SizedBox(width: 8),
            Text(
              '📍 Location Shared',
              style: TextStyle(
                color: message['isMe'] ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          message['location'] ?? 'Koramangala, Bangalore',
          style:
              TextStyle(color: message['isMe'] ? Colors.white70 : Colors.grey),
        ),
      ],
    );
  }

  Widget _buildFileMessage(Map<String, dynamic> message) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.attach_file,
            color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '📎 ${message['fileName'] ?? 'document.pdf'}',
              style: TextStyle(
                color: message['isMe'] ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${message['fileSize'] ?? '2.3'} MB',
              style: TextStyle(
                  color: message['isMe'] ? Colors.white70 : Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPollMessage(Map<String, dynamic> message) {
    return Container(
      width: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📊 ${message['question'] ?? 'Quick Poll'}',
            style: TextStyle(
              color: message['isMe'] ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          ...['Option A', 'Option B']
              .map(
                (option) => Container(
                  margin: EdgeInsets.only(bottom: 4),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: (message['isMe']
                        ? Colors.white.withOpacity(0.2)
                        : Color(0xFF6D28D9).withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    option,
                    style: TextStyle(
                      color: message['isMe'] ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }

  Widget _buildReminderMessage(Map<String, dynamic> message) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule,
            color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '⏰ Reminder Set',
              style: TextStyle(
                color: message['isMe'] ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              message['reminder'] ?? 'Meeting at 3 PM tomorrow',
              style: TextStyle(
                  color: message['isMe'] ? Colors.white70 : Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionsPanel() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      height: _showQuickActions ? 200 : 0,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // Must-Have Quick Actions
              Text('Quick Actions',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF6D28D9))),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(Icons.photo_library, 'Gallery',
                      Color(0xFF14B8A6), () => _handleGallery()),
                  _buildActionButton(
                      _isRecording ? Icons.stop : Icons.mic,
                      _isRecording ? 'Stop' : 'Voice',
                      Color(0xFFEC4899),
                      () => _handleVoiceMessage()),
                  _buildActionButton(Icons.contacts, 'Contact',
                      Color(0xFF6D28D9), () => _handleContactShare()),
                  _buildActionButton(Icons.location_on, 'Location',
                      Colors.orange, () => _handleLocationShare()),
                ],
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(Icons.attach_file, 'File', Colors.green,
                      () => _handleFileShare()),
                  _buildActionButton(Icons.schedule, 'Reminder', Colors.purple,
                      () => _handleReminder()),
                  _buildActionButton(
                      Icons.poll, 'Poll', Colors.blue, () => _handlePoll()),
                  _buildActionButton(Icons.event, 'Calendar', Colors.red,
                      () => _handleCalendarShare()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
      IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
        ],
      ),
    );
  }

  Widget _buildEnhancedInputArea() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Plus Button
          GestureDetector(
            onTap: () => setState(() => _showQuickActions = !_showQuickActions),
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _showQuickActions
                    ? Color(0xFF6D28D9)
                    : Color(0xFF6D28D9).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                _showQuickActions ? Icons.close : Icons.add,
                color: _showQuickActions ? Colors.white : Color(0xFF6D28D9),
              ),
            ),
          ),
          SizedBox(width: 8),

          // Text Input
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xFFF3E8FF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextField(
                controller: _messageController,
                style: TextStyle(color: Color(0xFF1F2937)),
                decoration: InputDecoration(
                  hintText: _isSecretChat
                      ? '🔒 Secret message...'
                      : _isTemporaryChat
                          ? '⏱️ Temporary message...'
                          : 'Type a message...',
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                ),
              ),
            ),
          ),

          SizedBox(width: 8),

          // Send Button
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFEC4899), Color(0xFF14B8A6)],
              ),
              shape: BoxShape.circle,
            ),
            child: FloatingActionButton.small(
              backgroundColor: Colors.transparent,
              elevation: 0,
              onPressed: _sendMessage,
              child: Icon(Icons.send, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  // Action Handlers
  void _handleGallery() {
    setState(() {
      messages.add({
        'text': '📷 Image from gallery',
        'isMe': true,
        'time': 'Now',
        'type': 'image',
      });
    });
    _showFeatureDemo('Gallery Upload');
  }

  void _handleVoiceMessage() {
    setState(() {
      _isRecording = !_isRecording;
      if (!_isRecording) {
        messages.add({
          'text': 'Voice message',
          'isMe': true,
          'time': 'Now',
          'type': 'audio',
          'duration': '15',
        });
      }
    });
    _showFeatureDemo(_isRecording ? 'Recording...' : 'Voice message sent');
  }

  void _handleContactShare() {
    setState(() {
      messages.add({
        'text': '👤 Contact: John Doe (+91 9876543210)',
        'isMe': true,
        'time': 'Now',
        'type': 'contact',
      });
    });
    _showFeatureDemo('Contact Shared');
  }

  void _handleLocationShare() {
    setState(() {
      messages.add({
        'text': 'Location shared',
        'isMe': true,
        'time': 'Now',
        'type': 'location',
        'location': 'Koramangala, Bangalore',
      });
    });
    _showFeatureDemo('Location Shared');
  }

  void _handleFileShare() {
    setState(() {
      messages.add({
        'text': 'File shared',
        'isMe': true,
        'time': 'Now',
        'type': 'file',
        'fileName': 'presentation.pdf',
        'fileSize': '2.3',
      });
    });
    _showFeatureDemo('File Shared');
  }

  void _handleReminder() {
    setState(() {
      messages.add({
        'text': 'Reminder created',
        'isMe': true,
        'time': 'Now',
        'type': 'reminder',
        'reminder': 'Meeting at 3 PM tomorrow',
      });
    });
    _showFeatureDemo('Reminder Set');
  }

  void _handlePoll() {
    setState(() {
      messages.add({
        'text': 'Poll created',
        'isMe': true,
        'time': 'Now',
        'type': 'poll',
        'question': 'Which time works better for the meeting?',
      });
    });
    _showFeatureDemo('Poll Created');
  }

  void _handleCalendarShare() {
    setState(() {
      messages.add({
        'text': '📅 Calendar Event: Team Meeting - Dec 15, 2024 at 3:00 PM',
        'isMe': true,
        'time': 'Now',
        'type': 'calendar',
      });
    });
    _showFeatureDemo('Calendar Event Shared');
  }

  void _handleChatTypeSelection(String type) {
    setState(() {
      if (type == 'temporary') {
        _isTemporaryChat = !_isTemporaryChat;
        _isSecretChat = false;
      } else if (type == 'secret') {
        _isSecretChat = !_isSecretChat;
        _isTemporaryChat = false;
      }
    });
    _showFeatureDemo(type == 'temporary'
        ? 'Temporary Chat ${_isTemporaryChat ? 'Enabled' : 'Disabled'}'
        : 'Secret Chat ${_isSecretChat ? 'Enabled' : 'Disabled'}');
  }

  void _handleChatOptions(String option) {
    switch (option) {
      case 'secret':
        setState(() => _isSecretChat = !_isSecretChat);
        _showFeatureDemo(
            'Secret Chat ${_isSecretChat ? 'Enabled' : 'Disabled'}');
        break;
      case 'vault':
        _showFeatureDemo('Vault Access - Demo Mode');
        break;
      case 'lock':
        _showFeatureDemo('Chat Lock - Demo Mode');
        break;
      case 'disappearing':
        _showFeatureDemo('Disappearing Messages - Demo Mode');
        break;
    }
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        messages.add({
          'text': _messageController.text,
          'isMe': true,
          'time': 'Now',
          'type': 'text',
        });
      });
      _messageController.clear();
      setState(() => _showQuickActions = false);
    }
  }

  void _showFeatureDemo(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Demo Mode'),
        backgroundColor: Color(0xFF6D28D9),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
