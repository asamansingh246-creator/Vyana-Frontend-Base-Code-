import 'package:flutter/material.dart';
import 'package:vyana_frontend/widgets/custom_app_bar.dart';

// REPLACE your existing SettingsScreen class with this:
class SettingsScreen extends StatefulWidget {
  final Function(double) onFontSizeChanged;

  const SettingsScreen({Key? key, required this.onFontSizeChanged})
      : super(key: key);

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedFontSize = 'Normal';
  final Map<String, double> _fontSizes = {
    'Small': 12.0,
    'Normal': 16.0,
    'Large': 20.0,
    'Extra Large': 24.0,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Settings'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Section
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF6D28D9),
                    child: Text('U',
                        style: TextStyle(fontSize: 24, color: Colors.white)),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('User Name',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6D28D9))),
                        Text('+91 9876543210',
                            style: TextStyle(color: Colors.grey)),
                        Text('Tap to add bio',
                            style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Edit',
                        style: TextStyle(color: Color(0xFFEC4899))),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // App Preferences Section
            _buildSettingsSection('App Preferences', [
              ListTile(
                leading: Text('🔤', style: TextStyle(fontSize: 20)),
                title: Text('Font Size',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(
                    '$_selectedFontSize (${_fontSizes[_selectedFontSize]!.toInt()}sp)',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                trailing: DropdownButton<String>(
                  value: _selectedFontSize,
                  underline: SizedBox(),
                  items: _fontSizes.keys.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedFontSize = newValue;
                      });

                      print(
                          'DEBUG: Changing font to $newValue (${_fontSizes[newValue]!}sp)'); // ADD THIS
                      widget.onFontSizeChanged(_fontSizes[newValue]!);

                      // Apply font size globally through callback
                      widget.onFontSizeChanged(_fontSizes[newValue]!);

                      _showFontSizeDialog();
                    }
                  },
                ),
              ),
            ]),

            // Account Settings
            _buildSettingsSection('Account', [
              _buildSettingTile('🔐', 'Security & Notifications',
                  'Two-step verification, security alerts'),
              _buildSettingTile(
                  '📱', 'Change Number', 'Transfer account to new number'),
            ]),

            // Privacy Settings
            _buildSettingsSection('Privacy', [
              _buildSettingTile(
                  '🚫', 'Blocked Contacts', 'Manage blocked users'),
              _buildSettingTile(
                  '⏰', 'Disappearing Messages', 'Set default message timer'),
            ]),

            SizedBox(height: 20),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Logout functionality - Demo mode')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFontSizeDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Font Size Applied! ✨'),
          content: Text(
              'Font size changed to $_selectedFontSize globally. Check other screens to see the changes!'),
          actions: [
            TextButton(
              child:
                  Text('Awesome!', style: TextStyle(color: Color(0xFF6D28D9))),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> items) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D28D9))),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildSettingTile(String icon, String title, String subtitle) {
    return ListTile(
      leading: Text(icon, style: TextStyle(fontSize: 20)),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle:
          Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey)),
      trailing:
          Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF14B8A6)),
      onTap: () {},
    );
  }
}
