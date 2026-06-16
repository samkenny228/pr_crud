import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CommentReadController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Stream that reads all comments in real-time
  Stream<QuerySnapshot> getComments() {
    return _db
        .collection('comments')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}