import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vitualcomplaintbox/providers/authProvider.dart';
import 'package:vitualcomplaintbox/screens/dashboardScreen.dart';
import 'package:vitualcomplaintbox/screens/welcomeScreen.dart';

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    
    return FutureBuilder(
      future: auth.tryAutoLogin(),
      builder: (ctx, authResultSnapshot) {
        // Add debug prints to track the flow
        print('FutureBuilder state: ${authResultSnapshot.connectionState}');
        
        if (authResultSnapshot.connectionState == ConnectionState.waiting) {
          print('Showing loading indicator');
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        
        return Consumer<AuthProvider>(
          builder: (ctx, authData, child) {
            print('Consumer rebuild - isAuth: ${authData.isAuth}');
            
            if (authData.isAuth) {
              print('Navigating to Dashboard');
              return Dashboardscreen();
            }
            print('Showing WelcomeScreen');
            return WelcomeScreen();
          },
        );
      },
    );
  }
}