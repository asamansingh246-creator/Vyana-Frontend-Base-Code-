import 'package:flutter/material.dart';
import 'package:vyana_frontend/widgets/custom_app_bar.dart';

class CommunityScreen extends StatefulWidget {
  @override
  _CommunityScreenState createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  String selectedCategory = 'All';

  final Map<String, List<Map<String, dynamic>>> categorizedEvents = {
    'Sports': [
      {
        'title': 'Cricket Tournament',
        'location': 'Cubbon Park',
        'time': 'Tomorrow 6 AM',
        'subcategory': 'Cricket',
        'icon': '🏏'
      },
      {
        'title': 'Basketball League',
        'location': 'Kanteerava Stadium',
        'time': 'Sunday 4 PM',
        'subcategory': 'Basketball',
        'icon': '🏀'
      },
      {
        'title': 'Football Championship',
        'location': 'Sree Kanteerava Stadium',
        'time': 'Next Week',
        'subcategory': 'Football',
        'icon': '⚽'
      },
    ],
    'Celebrations': [
      {
        'title': 'Diwali Celebration',
        'location': 'Lalbagh Gardens',
        'time': 'Oct 24, 7 PM',
        'subcategory': 'Festival',
        'icon': '🪔'
      },
      {
        'title': 'New Year Party',
        'location': 'UB City Mall',
        'time': 'Dec 31, 9 PM',
        'subcategory': 'Party',
        'icon': '🎉'
      },
      {
        'title': 'Independence Day',
        'location': 'Freedom Park',
        'time': 'Aug 15, 8 AM',
        'subcategory': 'National',
        'icon': '🇮🇳'
      },
    ],
    'Medical': [
      {
        'title': 'Blood Donation Camp',
        'location': 'Koramangala',
        'time': 'Today 5 PM',
        'subcategory': 'Blood',
        'icon': '🩸'
      },
      {
        'title': 'Plasma Donation Drive',
        'location': 'Jayanagar',
        'time': 'Tomorrow 10 AM',
        'subcategory': 'Plasma',
        'icon': '💉'
      },
      {
        'title': 'Health Checkup Camp',
        'location': 'Whitefield',
        'time': 'This Weekend',
        'subcategory': 'Health',
        'icon': '🏥'
      },
    ],
    'Music': [
      {
        'title': 'Rock Concert',
        'location': 'Palace Grounds',
        'time': 'Fri 8 PM',
        'subcategory': 'Concert',
        'icon': '🎸'
      },
      {
        'title': 'Classical Music Festival',
        'location': 'Chowdiah Memorial Hall',
        'time': 'Sat 6 PM',
        'subcategory': 'Classical',
        'icon': '🎵'
      },
      {
        'title': 'DJ Night',
        'location': 'Hard Rock Cafe',
        'time': 'Sat 9 PM',
        'subcategory': 'Electronic',
        'icon': '🎧'
      },
    ],
    'Educational': [
      {
        'title': 'Tech Hackathon',
        'location': 'IISc Campus',
        'time': 'Next Month',
        'subcategory': 'Hackathon',
        'icon': '💻'
      },
      {
        'title': 'Career Fair',
        'location': 'BMS College',
        'time': 'Dec 15, 10 AM',
        'subcategory': 'Fair',
        'icon': '👔'
      },
      {
        'title': 'Science Exhibition',
        'location': 'Visvesvaraya Museum',
        'time': 'This Weekend',
        'subcategory': 'Exhibition',
        'icon': '🔬'
      },
    ],
    'Culture': [
      {
        'title': 'Dasara Celebrations',
        'location': 'Mysore Palace',
        'time': 'Oct 12-22',
        'subcategory': 'Festival',
        'icon': '🏛️'
      },
      {
        'title': 'Kannada Rajyotsava',
        'location': 'Vidhana Soudha',
        'time': 'Nov 1, 9 AM',
        'subcategory': 'Cultural',
        'icon': '🎭'
      },
      {
        'title': 'Art Exhibition',
        'location': 'National Gallery',
        'time': 'All Week',
        'subcategory': 'Art',
        'icon': '🎨'
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Community'),
      body: Column(
        children: [
          // Header Section
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Regional Feed',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D28D9))),
                Text('Powered by community + NavIC emergency hooks',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),

          // Category Filter
          Container(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              children: _buildCategoryTabs(),
            ),
          ),

          SizedBox(height: 16),

          // Events List
          Expanded(
            child: _buildEventsList(),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCategoryTabs() {
    List<String> categories = ['All', ...categorizedEvents.keys];

    return categories.map((category) {
      bool isSelected = selectedCategory == category;
      return GestureDetector(
        onTap: () => setState(() => selectedCategory = category),
        child: Container(
          margin: EdgeInsets.only(right: 12),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFF6D28D9) : Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: isSelected ? Color(0xFF6D28D9) : Colors.grey.shade300,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Color(0xFF6D28D9).withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
          child: Text(
            category,
            style: TextStyle(
              color: isSelected ? Colors.white : Color(0xFF6D28D9),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildEventsList() {
    List<Map<String, dynamic>> eventsToShow;

    if (selectedCategory == 'All') {
      eventsToShow = [];
      categorizedEvents.forEach((category, events) {
        eventsToShow
            .addAll(events.map((event) => {...event, 'category': category}));
      });
    } else {
      eventsToShow = categorizedEvents[selectedCategory]
              ?.map((event) => {...event, 'category': selectedCategory})
              .toList() ??
          [];
    }

    if (eventsToShow.isEmpty) {
      return Center(
        child: Text(
          'No events found in $selectedCategory',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: eventsToShow.length,
      itemBuilder: (context, index) {
        return _buildEventCard(eventsToShow[index]);
      },
    );
  }

  Widget _buildEventCard(Map<String, dynamic> event) {
    Color categoryColor = _getCategoryColor(event['category']);

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Event Icon
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    event['icon'],
                    style: TextStyle(fontSize: 24),
                  ),
                ),

                SizedBox(width: 16),

                // Event Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event['title'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '📍 ${event['location']} • ⏰ ${event['time']}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: categoryColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              event['category'],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              event['subcategory'],
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Action Buttons
                Column(
                  children: [
                    IconButton(
                      icon: Icon(Icons.favorite_border, color: categoryColor),
                      onPressed: () =>
                          _showFeatureDemo('Interested in ${event['title']}'),
                    ),
                    IconButton(
                      icon: Icon(Icons.share, color: Color(0xFF14B8A6)),
                      onPressed: () =>
                          _showFeatureDemo('Sharing ${event['title']}'),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 12),

            // Action Buttons Row
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        _showFeatureDemo('Joined ${event['title']}'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: categoryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Join Event'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _showFeatureDemo(
                        'More details about ${event['title']}'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: categoryColor,
                      side: BorderSide(color: categoryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Details'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Sports':
        return Color(0xFF14B8A6); // Teal
      case 'Celebrations':
        return Color(0xFFEC4899); // Hot Pink
      case 'Medical':
        return Colors.red;
      case 'Music':
        return Colors.purple;
      case 'Educational':
        return Color(0xFF6D28D9); // Royal Purple
      case 'Culture':
        return Colors.orange;
      default:
        return Color(0xFF6D28D9);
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
}
