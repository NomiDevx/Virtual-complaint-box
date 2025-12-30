import 'package:flutter/material.dart';
import '../screens/complaintsViewScreen.dart';

class Complaintstitle extends StatelessWidget {
  final String id;
  final String title;
  final String description;
  final String imageURL;
  final bool resolved;
  final int index; // Add index parameter

  const Complaintstitle({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.imageURL,
    required this.resolved,
    required this.index, // Accept index from the list
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        // side: BorderSide(color: Colors.white60, width: 0.5),
        // backgroundcolor ;
        borderRadius: BorderRadius.circular(5),
      ),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: SizedBox(
          width: 50,
          height: 50,
          child: Image.network(imageURL, fit: BoxFit.cover),
        ),
      ),
      title: Text(title, style: TextStyle(color: Colors.white)),
      trailing: TextButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            Complaintsviewscreen.routeName,
            arguments: id, // Pass id instead of index
          );
        },
        child: Text('View', style: TextStyle(color: Colors.amber)),
      ),
    );
  }
}
