import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:provider/provider.dart';
import 'package:vitualcomplaintbox/screens/addCompliants.dart';

import '../providers/complaint_provider.dart';
import '../providers/complaint.dart';
import '../widgets/complaintsTitle.dart';
import '../screens/settingScreen.dart';
import '../screens/searchScreen.dart';
import '../screens/eventPage.dart';

class Dashboardscreen extends StatefulWidget {
  // const Dashboardscreen({super.key});

  @override
  _DashboardscreenState createState() => _DashboardscreenState();

  static const routeName = '/dashboard-screen';
}

class _DashboardscreenState extends State<Dashboardscreen> {
  String _selectedFilter = 'all';
  final int _selectedIndex = 0;
  var _isInit = true;
  var _isloading = false;

  Future<void> _refreshComplaints(BuildContext context) async {
    await Provider.of<ComplaintProvider>(
      context,
      listen: false,
    ).fetchAndSetComplaint1();
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      setState(() {
        _isloading = true;
      });
      Provider.of<ComplaintProvider>(context).fetchAndSetComplaint1().then((_) {
        setState(() {
          _isloading = false;
        });
      });
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final complaintsItems = Provider.of<ComplaintProvider>(context);

    double resolvedComplaintsPercent =
        complaintsItems.complaints.isNotEmpty
            ? (complaintsItems.resolvedComplaints.length /
                    complaintsItems.complaints.length) *
                100
            : 0.0;

    List<Complaint> filteredComplaints;
    switch (_selectedFilter) {
      case 'resolved':
        filteredComplaints = complaintsItems.resolvedComplaints;
        break;
      case 'unresolved':
        filteredComplaints = complaintsItems.unresolvedCompalints;
        break;
      default:
        filteredComplaints = complaintsItems.complaints;
    }

    List<Widget> pages = [
      Dashboardscreen(),
      AddComplaints(),
      SearchScreen(),
      EventsPage(),
      Settingscreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.black87,
      body: RefreshIndicator(
        onRefresh: () => _refreshComplaints(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Top Container
              Column(
                children: [
                  Center(
                    child: Text(
                      'Complaints Box',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  SizedBox(height: 10),
                  CircularPercentIndicator(
                    lineWidth: 10.0,
                    progressColor: Colors.green,
                    percent:
                        complaintsItems.complaints.isNotEmpty
                            ? (complaintsItems.totalResolvedComplaints /
                                complaintsItems.complaints.length)
                            : 0.0,
                    radius: 100,
                    backgroundColor: Theme.of(context).primaryColor,
                    animateToInitialPercent: true,
                    animation: true,
                    animationDuration: 1200,
                    curve: Curves.easeInOut,
                    arcType: ArcType.HALF,
                    arcBackgroundColor: Colors.grey,
                    center: Text(
                      ' $resolvedComplaintsPercent% \n Complaints Resolved',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),
              // Cards Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 100,
                    width: 145,
                    child: Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            complaintsItems.complaints.length.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.amber,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.amberAccent,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Total Complaints',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.black,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 100,
                    width: 145,
                    child: Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            complaintsItems.totalResolvedComplaints.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.greenAccent,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Resolved Complaints',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.black,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 100,
                    width: 145,
                    child: Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            complaintsItems.totalUnresolvedComplaints
                                .toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.redAccent,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'UnResolved Complaints',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.black,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Filter Buttons Row
              _isloading
                  ? Center(child: CircularProgressIndicator())
                  : Container(
                    margin: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _selectedFilter =
                                  'resolved'; // Update filter to resolved
                            });
                          },
                          child: Text(
                            'Resolved',
                            style: TextStyle(
                              color:
                                  _selectedFilter == 'resolved'
                                      ? Colors
                                          .green // Highlight active filter
                                      : Colors.white,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _selectedFilter =
                                  'unresolved'; // Update filter to unresolved
                            });
                          },
                          child: Text(
                            'Unresolved',
                            style: TextStyle(
                              color:
                                  _selectedFilter == 'unresolved'
                                      ? Colors
                                          .red // Highlight active filter
                                      : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              SizedBox(height: 2),
              // ListView inside Expanded
              Expanded(
                child: Consumer<ComplaintProvider>(
                  builder: (context, complaintsItems, child) {
                    List<Complaint> filteredComplaints;
                    switch (_selectedFilter) {
                      case 'resolved':
                        filteredComplaints = complaintsItems.resolvedComplaints;
                        break;
                      case 'unresolved':
                        filteredComplaints =
                            complaintsItems.unresolvedCompalints;
                        break;
                      default:
                        filteredComplaints = complaintsItems.complaints;
                    }
                    return ListView.builder(
                      itemCount:
                          filteredComplaints.length, // Use the filtered list
                      itemBuilder: (context, index) {
                        return Hero(
                          tag: filteredComplaints[index].id,
                          child: Complaintstitle(
                            id: filteredComplaints[index].id,
                            title: filteredComplaints[index].title,
                            imageURL: filteredComplaints[index].imageUrl,
                            description: filteredComplaints[index].description,
                            resolved: filteredComplaints[index].resolved,
                            index: index,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        height: 60,
        color:
            Theme.of(
              context,
            ).primaryColor, // Background color of the navigation bar
        buttonBackgroundColor:
            Theme.of(
              context,
            ).colorScheme.secondary, // Background color of the selected button
        backgroundColor:
            Colors.transparent, // Background color behind the navigation bar
        animationDuration: const Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
            // _selectedIndex = index;
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => pages[index]));
          });
        },
        items: const [
          Icon(Icons.home, color: Colors.white), // Home icon
          Icon(Icons.add, color: Colors.white), // Search icon
          Icon(Icons.search_rounded, color: Colors.white), // Profile icon
          Icon(
            Icons.event_available_rounded,
            color: Colors.white,
          ), // Profile icon
          Icon(Icons.settings, color: Colors.white), // Profile icon
        ],
      ),
    );
  }
}
