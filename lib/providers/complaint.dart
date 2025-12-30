import 'package:http/http.dart' as http;
import 'dart:convert';

import '../models/httpsException.dart';

class Complaint {
  final String id;
  final String title;
  final String imageUrl;
  final String description;
  bool resolved = false;

  Complaint({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.resolved,
  });

  void toggleResolved() async {
    resolved = !resolved;
    final url =
        'https://virtualcomplaintbox-e0582-default-rtdb.firebaseio.com/complaints/$id.json';
    try {
      await http.patch(
        Uri.parse(url),
        body: json.encode({'resolved': resolved}),
      );
      final response = await http.patch(
        Uri.parse(url),
        body: json.encode({'resolved': resolved}),
      );
      if (response.statusCode >= 400) {
        resolved = !resolved;
        throw Httpsexception('could not update!');
      }
    } catch (error) {
      resolved = !resolved;
      throw error;
    }
  }
}
