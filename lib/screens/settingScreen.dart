import 'package:flutter/material.dart';

import '../screens/reportProblem.dart';
import '../screens/policiesScreen.dart';
import '../screens/editProfileScreen.dart';
// import '../screens/reportProblem.dart';
import '../screens/helpScreen.dart';

class Settingscreen extends StatelessWidget {
  static const routeName = '/setting';

  const Settingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Align content to left
            children: [
              // Back Button at Top Left
              IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white, size: 30),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              // Title
              Center(
                child: Column(
                  children: [
                    Text('Settings', style: TextStyle(color: Colors.white)),
                    SizedBox(height: 10),

                    // Increased CircleAvatar size
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Theme.of(context).primaryColor,
                      child: Icon(
                        Icons.manage_accounts,
                        color: Colors.black,
                        size: 50,
                      ),
                    ),

                    SizedBox(height: 5),
                    ActionChip(
                      label: Text(
                        'Edit Profile',
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.grey[700],
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfileScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Left-aligned "General"
              Text('General', style: TextStyle(color: Colors.white)),

              SizedBox(height: 5),

              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        'Change Password',
                        style: TextStyle(color: Colors.white),
                      ),
                      leading: Icon(
                        Icons.password_rounded,
                        color: Colors.white,
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                      ),
                    ),
                    Divider(thickness: 0.5, color: Colors.white),
                    ListTile(
                      title: Text(
                        'Update Profile',
                        style: TextStyle(color: Colors.white),
                      ),
                      leading: Icon(Icons.person_rounded, color: Colors.white),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfileScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              // Left-aligned "Help & Legal"
              Text('Help & Legal', style: TextStyle(color: Colors.white)),

              SizedBox(height: 5),

              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        'Help',
                        style: TextStyle(color: Colors.white),
                      ),
                      leading: Icon(
                        Icons.help_center_rounded,
                        color: Colors.white,
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HelpScreen()),
                        );
                      },
                    ),
                    Divider(thickness: 0.5, color: Colors.white),
                    ListTile(
                      title: Text(
                        'Policies & Law',
                        style: TextStyle(color: Colors.white),
                      ),
                      leading: Icon(Icons.policy_rounded, color: Colors.white),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PoliciesScreen(),
                          ),
                        );
                      },
                    ),
                    Divider(thickness: 0.5, color: Colors.white),
                    ListTile(
                      title: Text(
                        'Report Problem',
                        style: TextStyle(color: Colors.white),
                      ),
                      leading: Icon(
                        Icons.report_gmailerrorred_rounded,
                        color: Colors.white,
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ReportProblemScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: ListTile(
                  title: Text('Logout', style: TextStyle(color: Colors.red)),
                  leading: Icon(Icons.logout_rounded, color: Colors.red),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white,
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
