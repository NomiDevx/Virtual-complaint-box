import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/complaint.dart';
import '../providers/complaint_provider.dart';
import '../screens/updateComplaints.dart';

class Complaintsviewscreen extends StatelessWidget {
  static const routeName = '/complaint-view';

  const Complaintsviewscreen({super.key});
  @override
  Widget build(BuildContext context) {
    final complaintId = ModalRoute.of(context)?.settings.arguments as String;

    final complaintData = Provider.of<ComplaintProvider>(context);

    // Find complaint by ID instead of index
    final selectedComplaint = complaintData.complaints.firstWhere(
      (complaint) => complaint.id == complaintId,
      orElse:
          () => Complaint(
            id: 'default',
            title: 'Unknown',
            description: 'No description available',
            imageUrl: '',
            resolved: false, // Added the required 'resolved' parameter
          ), // Handle case where complaint is not found
    );
    final scaffold = ScaffoldMessenger.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Complaint'),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                try {
                  Provider.of<ComplaintProvider>(
                    context,
                    listen: false,
                  ).deleteComplaints(complaintId);
                } catch (error) {
                  scaffold.showSnackBar(
                    SnackBar(
                      content: Text(
                        'Could not delete complaint. Please try again later.',
                      ),
                    ),
                  );
                }
                Navigator.of(context).pop();
              } else if (value == 'update') {
                Navigator.of(
                  context,
                ).pushNamed('/update-complaint', arguments: complaintId);
              }
            },
            itemBuilder:
                (context) => [
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                  PopupMenuItem(value: 'update', child: Text('Update')),
                ],
            icon: Icon(Icons.more_vert_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(5),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              selectedComplaint.imageUrl.isEmpty
                  ? Icon(Icons.image_not_supported_rounded)
                  : Image.network(
                    selectedComplaint.imageUrl,
                    fit: BoxFit.cover,
                  ),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: ListTile(
                  title: Text(
                    'Title: ${selectedComplaint.title}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Description:',
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.start,
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: ListTile(
                  title: Text(
                    selectedComplaint.description,
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
