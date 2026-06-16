import 'package:cloud_firestore/cloud_firestore.dart';

class CommentEditController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> updateComment({
    required String docId,
    required String newName,
    required String newComment,
  }) async {
    try {
      await _db.collection('comments').doc(docId).update({
        'name': newName,
        'comment': newComment,
        'timestamp': FieldValue.serverTimestamp(), // updates time
      });
      print("Comment updated successfully!");
    } catch (e) {
      print("Error updating comment: $e");
    }
  }
}
