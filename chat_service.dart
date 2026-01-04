import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:vyana_frontend/models/message_model.dart';
import 'package:vyana_frontend/models/chat_model.dart';
import 'package:vyana_frontend/services/storage_service.dart';

class ChatService {
  // Method to get messages for a specific chat
  Future<List<MessageModel>> getMessages(String chatId) async {
    final messagesData =
        await StorageService.getData<List>('khabar_msgs_$chatId');
    if (messagesData != null) {
      return messagesData.map((json) => MessageModel.fromJson(json)).toList();
    }

    return [
      MessageModel(
        id: 'm1',
        isMe: false,
        text: 'Hi! This is $chatId',
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      ),
      MessageModel(
        id: 'm2',
        isMe: true,
        text: 'Hello 👋',
        timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
      ),
    ];
  }

  // Method to send a message
  Future<void> sendMessage(String chatId, String text,
      {bool isSecret = false}) async {
    final messages = await getMessages(chatId);
    final newMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      isMe: true,
      text: text,
      timestamp: DateTime.now(),
      isSecret: isSecret,
    );

    messages.add(newMessage);
    final messagesJson = messages.map((msg) => msg.toJson()).toList();
    await StorageService.saveData('khabar_msgs_$chatId', messagesJson);
  }

  // Your Demo Data List
  List<ChatModel> getDemoChats() {
    return [
      ChatModel(
          id: 'c1',
          name: 'Aman',
          section: 'Personal',
          lastMessage: 'Hey, how are you?',
          time: '12:30 PM',
          unread: 2,
          online: true),
      ChatModel(
          id: 'c2',
          name: 'Family',
          section: 'Family',
          lastMessage: 'See you at dinner',
          time: '09:15 AM',
          unread: 0,
          online: false),
      ChatModel(
          id: 'c3',
          name: 'Office',
          section: 'Business',
          lastMessage: 'Meeting at 3 PM',
          time: 'Yesterday',
          unread: 1,
          online: true),
      ChatModel(
          id: 'g1',
          name: 'College Friends',
          section: 'Groups',
          lastMessage: 'Rahul: Party tonight!',
          time: '2 hours ago',
          unread: 3,
          online: true,
          isGroup: true,
          members: 5),
    ];
  }
} // <--- Properly closes the ChatService class
