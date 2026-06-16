import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CommentDeleteController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Delete a comment by document ID
  Future<void> deleteComment(String docId) async {
    try {
      await _db.collection('comments').doc(docId).delete();
      //print("Comment deleted successfully!");
    } catch (e) {
      //print("Error deleting comment: $e");
    }
  }
}
