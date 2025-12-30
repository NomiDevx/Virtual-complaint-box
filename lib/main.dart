import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../screens/dashboardScreen.dart';
import './providers/complaint_provider.dart';
import './screens/signupScreen.dart';
import './screens/welcomeScreen.dart';
import './screens/addCompliants.dart';
import './screens/complaintsViewScreen.dart';
import './providers/authProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, ComplaintProvider>(
          create: (context) => ComplaintProvider('', []),
          update:
              (context, authProvider, previousComplaintProvider) =>
                  ComplaintProvider(
                    authProvider.token ?? '',
                    previousComplaintProvider?.complaints ?? [],
                  ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Virtual Complaint Box',
        theme: ThemeData(
          primarySwatch: Colors.amber,
          primaryColor: Colors.amber,
          colorScheme: ColorScheme.fromSwatch().copyWith(
            secondary: Colors.black87,
          ),
          secondaryHeaderColor: Colors.black87,
        ),
        // home: AuthWrapper(),
        home: Dashboardscreen(),
        routes: {
          '/addcomplaints': (context) => AddComplaints(),
          '/complaint-view': (context) => Complaintsviewscreen(),
          '/signup-screen': (context) => SignUpScreen(),
          '/dashboard-screen': (context) => Dashboardscreen(),
        },
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return FutureBuilder(
      future: auth.tryAutoLogin(),
      builder: (ctx, authResultSnapshot) {
        if (authResultSnapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return Consumer<AuthProvider>(
          builder: (ctx, authData, child) {
            if (authData.isAuth) {
              return Dashboardscreen();
            }
            return WelcomeScreen();
          },
        );
      },
    );
  }
}
