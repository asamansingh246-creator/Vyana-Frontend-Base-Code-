import 'package:flutter/material.dart';

class ChatModel {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final int unread;
  final bool online;
  final bool isGroup;
  final bool ismuted;
  final String? section;

  ChatModel({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unread,
    required this.online,
    this.isGroup = false,
    this.ismuted = false,
    this.section,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      lastMessage: json['lastMessage'] ?? '',
      time: json['time'] ?? '',
      unread: json['unread'] ?? 0,
      online: json['online'] ?? false,
      isGroup: json['isGroup'] ?? false,
      ismuted: json['ismuted'] ?? false,
      section: json['section'],
    );
  }
}
