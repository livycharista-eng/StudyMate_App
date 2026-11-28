import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String get _uid {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('User is not logged in.');
    }

    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> _collection(
    String collectionName,
  ) {
    return _firestore
        .collection('users')
        .doc(_uid)
        .collection(collectionName);
  }

  // TASKS
  CollectionReference<Map<String, dynamic>> get tasks =>
      _collection('tasks');

  // SCHEDULES
  CollectionReference<Map<String, dynamic>> get schedules =>
      _collection('schedules');

  // STUDY SESSIONS
  CollectionReference<Map<String, dynamic>> get studySessions =>
      _collection('study_sessions');

  // PROFILE
  DocumentReference<Map<String, dynamic>> get profile =>
      _firestore.collection('users').doc(_uid);
}