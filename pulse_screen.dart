import 'package:flutter/material.dart';
import 'package:vyana_frontend/widgets/custom_app_bar.dart';
import 'package:vyana_frontend/models/pulse_post_model.dart';

// Pulse Screen - Twitter-like sharing feature
class PulseScreen extends StatefulWidget {
  @override
  _PulseScreenState createState() => _PulseScreenState();
}

class _PulseScreenState extends State<PulseScreen> {
  final TextEditingController _postController = TextEditingController();
  List<PulsePost> _posts = [];

  @override
  void initState() {
    super.initState();
    _loadMockPosts();
  }

  void _loadMockPosts() {
    _posts = [
      PulsePost(
        id: '1',
        userName: 'Priya Sharma',
        content:
            'Just finished my morning jog! Nothing beats the fresh air in Bangalore 🌅 #MorningMotivation',
        timeAgo: '2 min ago',
        likes: 12,
        comments: 3,
        isLiked: false,
      ),
      PulsePost(
        id: '2',
        userName: 'Rahul Kumar',
        content:
            'Anyone else excited for the weekend? Planning to visit Lalbagh Botanical Gardens! 🌳',
        timeAgo: '15 min ago',
        likes: 8,
        comments: 2,
        isLiked: true,
      ),
      PulsePost(
        id: '3',
        userName: 'Ananya Patel',
        content:
            'Coffee tastes better when shared with friends ☕ Missing my college gang!',
        timeAgo: '1 hour ago',
        likes: 25,
        comments: 7,
        isLiked: false,
      ),
      PulsePost(
        id: '4',
        userName: 'Vikram Singh',
        content:
            'Just launched my startup! Dreams do come true with hard work 🚀 #Entrepreneurship #MakeInIndia',
        timeAgo: '3 hours ago',
        likes: 47,
        comments: 12,
        isLiked: true,
      ),
      PulsePost(
        id: '5',
        userName: 'Meera Reddy',
        content:
            'Monsoon vibes in Mumbai 🌧️ There\'s something magical about the first rain of the season!',
        timeAgo: '5 hours ago',
        likes: 31,
        comments: 9,
        isLiked: false,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Pulse'),
      body: Column(
        children: [
          // Post Creation Section
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF6D28D9).withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Color(0xFF6D28D9),
                      child: Text('You',
                          style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                    SizedBox(width: 12),
                    Text('Share your thoughts',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6D28D9))),
                  ],
                ),
                SizedBox(height: 12),
                TextField(
                  controller: _postController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'What\'s on your mind?',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF6D28D9)),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.image, color: Color(0xFF14B8A6)),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text('Image upload - Demo mode')),
                            );
                          },
                        ),
                        IconButton(
                          icon:
                              Icon(Icons.location_on, color: Color(0xFFEC4899)),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text('Location share - Demo mode')),
                            );
                          },
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _createPost,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6D28D9),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text('Pulse'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Posts Feed
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                return _buildPulsePost(_posts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPulsePost(PulsePost post) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF6D28D9).withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Color(0xFFEC4899),
                child: Text(post.userName[0],
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.userName,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(post.timeAgo,
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              Icon(Icons.more_horiz, color: Colors.grey),
            ],
          ),

          SizedBox(height: 12),

          // Post Content
          Text(
            post.content,
            style: TextStyle(fontSize: 15, height: 1.4),
          ),

          SizedBox(height: 16),

          // Interaction Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildInteractionButton(
                icon: post.isLiked ? Icons.favorite : Icons.favorite_border,
                label: '${post.likes}',
                color: post.isLiked ? Colors.red : Colors.grey,
                onTap: () => _toggleLike(post.id),
              ),
              _buildInteractionButton(
                icon: Icons.comment_outlined,
                label: '${post.comments}',
                color: Color(0xFF6D28D9),
                onTap: () => _showComments(post),
              ),
              _buildInteractionButton(
                icon: Icons.share_outlined,
                label: 'Share',
                color: Color(0xFF14B8A6),
                onTap: () => _sharePost(post),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(width: 4),
            Text(label, style: TextStyle(color: color, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  void _createPost() {
    if (_postController.text.trim().isNotEmpty) {
      setState(() {
        _posts.insert(
            0,
            PulsePost(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              userName: 'You',
              content: _postController.text,
              timeAgo: 'Just now',
              likes: 0,
              comments: 0,
              isLiked: false,
            ));
      });
      _postController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Your pulse has been shared!')),
      );
    }
  }

  void _toggleLike(String postId) {
    setState(() {
      int index = _posts.indexWhere((post) => post.id == postId);
      if (index != -1) {
        _posts[index] = PulsePost(
          id: _posts[index].id,
          userName: _posts[index].userName,
          content: _posts[index].content,
          timeAgo: _posts[index].timeAgo,
          likes: _posts[index].isLiked
              ? _posts[index].likes - 1
              : _posts[index].likes + 1,
          comments: _posts[index].comments,
          isLiked: !_posts[index].isLiked,
        );
      }
    });
  }

  void _showComments(PulsePost post) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text('Comments for ${post.userName}\'s post - Demo mode')),
    );
  }

  void _sharePost(PulsePost post) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sharing ${post.userName}\'s post - Demo mode')),
    );
  }
}
