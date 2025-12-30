import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'complaint.dart';
import '../models/httpsException.dart';

class ComplaintProvider with ChangeNotifier {
  List<Complaint> _complaints = [];

  // var totalComplaints=

  final String authToken;
  // final String userId;
  ComplaintProvider(this.authToken, this._complaints);
  // List<Complaint> get complaints => [..._complaints];

  List<Complaint> get complaints => [..._complaints];

  Future<void> fetchAndSetComplaint1() async {
    final url =
        'https://virtualcomplaintbox-e0582-default-rtdb.firebaseio.com/complaints.json?auth=$authToken';
    try {
      final response = await http.get(Uri.parse(url));
      final extractedData = json.decode(response.body) as Map<String, dynamic>;
      final List<Complaint> loadedComplaints = [];
      extractedData.forEach((complaintsId, complaintsData) {
        loadedComplaints.add(
          Complaint(
            id: complaintsId,
            title: complaintsData['title'],
            description: complaintsData['description'],
            imageUrl: complaintsData['imageUrl'],
            resolved: complaintsData['resolved'],
          ),
        );
      });
      _complaints = loadedComplaints;
      notifyListeners();
    } catch (error) {
      print(error);
      throw error;
    }
  }

  addComplaint(Complaint complaint) async {
    final url =
        'https://virtualcomplaintbox-e0582-default-rtdb.firebaseio.com/complaints.json?auth=$authToken';

    try {
      final response = await http.post(
        Uri.parse(url),
        body: json.encode({
          'title': complaint.title,
          'description': complaint.description,
          'imageUrl': complaint.imageUrl,
          'resolved': complaint.resolved,
        }),
      );
      final newComplaint = Complaint(
        id: json.decode(response.body)['name'],
        title: complaint.title,
        description: complaint.description,
        imageUrl: complaint.imageUrl,
        resolved: complaint.resolved,
      );
      _complaints.add(newComplaint);
      notifyListeners();
    } catch (error) {
      print(error);
      throw error;
    }
    // _complaints.add(complaint);
    // notifyListeners();
  }

  int get totalResolvedComplaints {
    return _complaints.where((complaint) => complaint.resolved).length;
  }

  int get totalUnresolvedComplaints {
    return _complaints.where((complaint) => !complaint.resolved).length;
  }

  // filter
  List<Complaint> get resolvedComplaints {
    return _complaints.where((complaints) => complaints.resolved).toList();
  }

  List<Complaint> get unresolvedCompalints {
    return _complaints.where((complaints) => !complaints.resolved).toList();
  }

  void addComplaintFromForm(String title, String description, String imageUrl) {
    final newComplaint = Complaint(
      id: DateTime.now().toString(),
      title: title,
      description: description,
      imageUrl: imageUrl,
      resolved: false,
    );
    addComplaint(newComplaint);
  }

  void deleteComplaints(String? complaintsId) async {
    if (complaintsId != null) {
      final url =
          'https://virtualcomplaintbox-e0582-default-rtdb.firebaseio.com/complaints/$complaintsId.json?auth=$authToken';
      final existingComplaintIndex = _complaints.indexWhere(
        (complaint) => complaint.id == complaintsId,
      );
      Complaint? existingComplaint = _complaints[existingComplaintIndex];
      _complaints.removeAt(existingComplaintIndex);
      http.Response response;
      try {
        response = await http.delete(Uri.parse(url));
        if (response.statusCode >= 400) {
          _complaints.insert(existingComplaintIndex, existingComplaint!);
          throw Httpsexception('could not delete!');
        }
        existingComplaint = null;
      } catch (error) {
        _complaints.insert(existingComplaintIndex, existingComplaint!);
        throw error;
      }
      notifyListeners();
    }
    ;
  }

  Future<void> updateComplaint(String id, Complaint newComplaint) async {
    final complaintIndex = _complaints.indexWhere(
      (complaint) => complaint.id == id,
    );

    if (complaintIndex >= 0) {
      final url =
          'https://virtualcomplaintbox-e0582-default-rtdb.firebaseio.com/complaints/$id.json?auth=$authToken';
      try {
        await http.patch(
          Uri.parse(url),
          body: json.encode({
            'title': newComplaint.title,
            'description': newComplaint.description,
            'imageUrl': newComplaint.imageUrl,
            'resolved': newComplaint.resolved,
          }),
        );
      } catch (error) {
        print(error);
        throw error;
      }

      _complaints[complaintIndex] = newComplaint;
      notifyListeners();
    } else {
      print('...');
    }
  }
}
