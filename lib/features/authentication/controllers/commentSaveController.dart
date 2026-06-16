import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CommentSaveController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController commentController = TextEditingController();

  Future<void> saveComment() async {
    final name = nameController.text.trim();
    final comment = commentController.text.trim();

    if (name.isEmpty || comment.isEmpty) {
      ///print("Please fill all fields");
      return;
    }

    await FirebaseFirestore.instance.collection('comments').add({
      'name': name,
      'comment': comment,
      'timestamp': FieldValue.serverTimestamp(),
    });

    ///print("Comment saved successfully!");

    // Clear fields
    nameController.clear();
    commentController.clear();
  }
}
