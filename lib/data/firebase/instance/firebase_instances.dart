import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseInstances {
  // Private constructor to prevent instantiation
  FirebaseInstances._privateConstructor();

  // The single instance of the class
  static final FirebaseInstances _instance = FirebaseInstances._privateConstructor();

  // Public factory method to return the single instance
  factory FirebaseInstances() {
    return _instance;
  }

  // Firestore instance
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Storage instance
  static final FirebaseStorage _storage = FirebaseStorage.instance;

  // Method to get Firestore instance
  FirebaseFirestore get firestore => _firestore;

  // Method to get Firebase Storage instance
  FirebaseStorage get storage => _storage;
}
