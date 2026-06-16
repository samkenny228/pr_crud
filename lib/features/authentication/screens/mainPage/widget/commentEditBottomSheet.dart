import 'package:flutter/material.dart';
import '../../../controllers/commentEditController.dart';
import '../../../../../utils/contants/size.dart';

void showCommentEditBottomSheet(
    BuildContext context,
    String docId,
    String currentName,
    String currentComment,
    ) {
  final nameController = TextEditingController(text: currentName);
  final commentController = TextEditingController(text: currentComment);
  final editController = CommentEditController();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: commentController,
              decoration: const InputDecoration(labelText: 'Comment'),
              minLines: 3,
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await editController.updateComment(
                    docId: docId,
                    newName: nameController.text.trim(),
                    newComment: commentController.text.trim(),
                  );
                  Navigator.pop(context); // close bottom sheet
                },
                child: const Text('Edit'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      );
    },
  );
}
