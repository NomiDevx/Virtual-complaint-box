import 'package:flutter/material.dart';

class PoliciesScreen extends StatelessWidget {
  static const routeName = '/policies';

  const PoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Policies & Law'),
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
              "Our Policies & Legal Information",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),

            // Policies Section using ExpansionTile
            Expanded(
              child: ListView(
                children: [
                  _buildPolicyItem(
                    "Privacy Policy",
                    "We respect your privacy and ensure that your data is protected.",
                  ),
                  _buildPolicyItem(
                    "Terms of Service",
                    "By using our app, you agree to the terms and conditions outlined here.",
                  ),
                  _buildPolicyItem(
                    "Refund Policy",
                    "Refunds are subject to the terms mentioned in our policy.",
                  ),
                  _buildPolicyItem(
                    "Community Guidelines",
                    "Users must adhere to the community rules to ensure a safe environment.",
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // More Information Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Redirecting to policies page...")),
                  );
                },
                icon: Icon(Icons.policy_rounded),
                label: Text("More Information"),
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

  // Function to create expandable policy items
  Widget _buildPolicyItem(String title, String description) {
    return Card(
      color: Colors.grey[800], // Dark theme card
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ExpansionTile(
        title: Text(
          title,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text(description, style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
