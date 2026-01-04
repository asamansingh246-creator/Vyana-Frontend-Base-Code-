import 'package:flutter/material.dart';

// Pulse Post Model
class PulsePost {
  final String id;
  final String userName;
  final String content;
  final String timeAgo;
  final int likes;
  final int comments;
  final bool isLiked;
  final String? imageUrl;

  PulsePost({
    required this.id,
    required this.userName,
    required this.content,
    required this.timeAgo,
    required this.likes,
    required this.comments,
    required this.isLiked,
    this.imageUrl,
  });
}
