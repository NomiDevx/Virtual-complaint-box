import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/complaint_provider.dart';
import '../providers/complaint.dart';
import '../widgets/complaintsTitle.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'all'; // Default filter

  @override
  Widget build(BuildContext context) {
    final complaintsItems = Provider.of<ComplaintProvider>(context);

    // Filter complaints based on search query and selected filter
    List<Complaint> filteredComplaints =
        complaintsItems.complaints.where((complaint) {
          bool matchesSearch =
              complaint.title.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ||
              complaint.description.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              );

          if (_selectedFilter == 'resolved') {
            return matchesSearch && complaint.resolved;
          } else if (_selectedFilter == 'unresolved') {
            return matchesSearch && !complaint.resolved;
          } else {
            return matchesSearch; // Show all complaints
          }
        }).toList();

    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        title: const Text('Search Complaints'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search complaints...',
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Colors.grey[800],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              style: TextStyle(color: Colors.white),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value; // Update search query
                });
              },
            ),
            const SizedBox(height: 10),
            // Filter Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FilterChip(
                  label: Text('All'),
                  selected: _selectedFilter == 'all',
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = 'all';
                    });
                  },
                  selectedColor: Theme.of(context).primaryColor,
                  labelStyle: TextStyle(
                    color:
                        _selectedFilter == 'all' ? Colors.white : Colors.black,
                  ),
                ),
                FilterChip(
                  label: Text('Resolved'),
                  selected: _selectedFilter == 'resolved',
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = 'resolved';
                    });
                  },
                  selectedColor: Colors.green,
                  labelStyle: TextStyle(
                    color:
                        _selectedFilter == 'resolved'
                            ? Colors.white
                            : Colors.black,
                  ),
                ),
                FilterChip(
                  label: Text('Unresolved'),
                  selected: _selectedFilter == 'unresolved',
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = 'unresolved';
                    });
                  },
                  selectedColor: Colors.red,
                  labelStyle: TextStyle(
                    color:
                        _selectedFilter == 'unresolved'
                            ? Colors.white
                            : Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // List of Complaints
            Expanded(
              child: ListView.builder(
                itemCount: filteredComplaints.length,
                itemBuilder: (context, index) {
                  return Complaintstitle(
                    id: filteredComplaints[index].id,
                    title: filteredComplaints[index].title,
                    imageURL: filteredComplaints[index].imageUrl,
                    description: filteredComplaints[index].description,
                    resolved: filteredComplaints[index].resolved,
                    index: index,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
