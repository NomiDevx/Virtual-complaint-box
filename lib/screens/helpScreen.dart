import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  static const routeName = '/help';

  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Help & Support'),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
      ),
      backgroundColor:
          Theme.of(context).colorScheme.secondary, // Background color

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              "Frequently Asked Questions",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),

            // FAQ Section using ExpansionTile
            Expanded(
              child: ListView(
                children: [
                  _buildFAQItem(
                    "How to reset my password?",
                    "Go to settings, select 'Change Password', and follow the instructions.",
                  ),
                  _buildFAQItem(
                    "How to contact support?",
                    "You can contact us via the support button below or email us at support@example.com.",
                  ),
                  _buildFAQItem(
                    "Where can I find policies?",
                    "Our policies can be found in the 'Policies & Law' section in settings.",
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Contact Support Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Contacting support...")),
                  );
                },
                icon: Icon(Icons.support_agent),
                label: Text("Contact Support"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Function to create expandable FAQ items
  Widget _buildFAQItem(String question, String answer) {
    return Card(
      color: Colors.grey[800], // Dark theme card
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ExpansionTile(
        title: Text(
          question,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text(answer, style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
