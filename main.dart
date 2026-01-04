import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package Imports (Best Practice)
import 'package:vyana_frontend/screens/chat_list_screen.dart';
import 'package:vyana_frontend/screens/chat_details_screen.dart';
import 'package:vyana_frontend/screens/login_screen.dart';
import 'package:vyana_frontend/screens/community_screen.dart';
import 'package:vyana_frontend/screens/zones_screen.dart';
import 'package:vyana_frontend/screens/pulse_screen.dart';
import 'package:vyana_frontend/screens/settings_screen.dart';
import 'package:vyana_frontend/widgets/custom_app_bar.dart';

void main() {
  runApp(VyanaApp());
}

class VyanaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vyana',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF6D28D9), // Royal Purple
        scaffoldBackgroundColor: Color(0xFFF3E8FF), // Soft Lavender
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF6D28D9),
          secondary: Color(0xFFEC4899), // Hot Pink
        ),
      ),
      home: AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  @override
  _AuthWrapperState createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return _isLoggedIn
        ? MainNavigationScreen()
        : LoginScreen(
            onLogin: () => setState(() => _isLoggedIn = true),
          );
  }
}

class MainNavigationScreen extends StatefulWidget {
  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    ChatListScreen(),
    CommunityScreen(),
    ZonesScreen(),
    PulseScreen(),
    SettingsScreen(onFontSizeChanged: (fontSize) {}), // ← Temporary fix
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF6D28D9), // Royal Purple
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on), label: 'Zones'),
          BottomNavigationBarItem(icon: Icon(Icons.waves), label: 'Pulse'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

class MainApp extends StatefulWidget {
  final Function(double) onFontSizeChanged;
  final double currentFontSize; // ADD THIS LINE

  const MainApp({
    Key? key,
    required this.onFontSizeChanged,
    required this.currentFontSize, // ADD THIS LINE
  }) : super(key: key);

  @override
  _MainAppState createState() => _MainAppState();
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  double _globalFontSize = 16.0;
  bool _isLoggedIn = false;

  void _updateFontSize(double newFontSize) {
    setState(() {
      _globalFontSize = newFontSize;
    });
  }

  void _handleLogin() {
    setState(() {
      _isLoggedIn = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khabar',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        textTheme: ThemeData.light().textTheme.apply(
              fontSizeFactor: _globalFontSize / 16.0,
            ),
      ),
      home: _isLoggedIn
          ? MainApp(
              onFontSizeChanged: _updateFontSize,
              currentFontSize: _globalFontSize,
            )
          : LoginScreen(onLogin: _handleLogin),
    );
  }
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      // ✅ CORRECT - Inside build method!
      Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome to Vyana! 🎉',
                  style: TextStyle(fontSize: widget.currentFontSize + 8)),
              Text('Home Screen',
                  style: TextStyle(fontSize: widget.currentFontSize)),
              Text('Font: ${widget.currentFontSize.toInt()}sp',
                  style: TextStyle(fontSize: 12, color: Colors.blue)),
            ],
          ),
        ),
      ),
      Scaffold(
        body: Center(
          child: Text('Chat Screen',
              style: TextStyle(fontSize: widget.currentFontSize)),
        ),
      ),
      SettingsScreen(onFontSizeChanged: widget.onFontSizeChanged),
    ];

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
