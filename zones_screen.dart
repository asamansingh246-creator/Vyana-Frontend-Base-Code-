import 'package:flutter/material.dart';
import 'package:vyana_frontend/widgets/custom_app_bar.dart';

// Zones Screen
class ZonesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Zones'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Zones',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D28D9))),
            SizedBox(height: 16),
            _buildZoneCard(context, 'Student Zone',
                'Get a unique Student ID. Keep your phone private in groups.'),
            _buildZoneCard(context, 'Business Zone',
                'Verified Business IDs build trust in chats.'),
          ],
        ),
      ),
    );
  }

  Widget _buildZoneCard(
      BuildContext context, String title, String description) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D28D9),
                    fontSize: 16)),
            SizedBox(height: 8),
            Text(description, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                String id = title.contains('Student')
                    ? 'STD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}'
                    : 'BIZ-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Generated ID: $id')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF14B8A6), // Teal accent
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Get ID'),
            ),
          ],
        ),
      ),
    );
  }
}
