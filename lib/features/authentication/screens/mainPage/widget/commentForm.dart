import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../utils/contants/size.dart';
import '../../../controllers/commentSaveController.dart';


class CommentForm extends StatelessWidget {
  CommentForm({
    super.key,
  });

  final commentController = CommentSaveController();

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [

          TextFormField(
            controller: commentController.nameController,
            decoration:  InputDecoration(
              prefixIcon: Icon(Iconsax.user),
              labelText: 'Name',
            ),
          ),

          SizedBox(height: TSizes.defaultSpace,),

          TextFormField(
            controller: commentController.commentController,
            decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.pen_add),
              labelText: 'Comment here',
              border: OutlineInputBorder(), // optional: gives textarea-style border
            ),
            keyboardType: TextInputType.multiline,
            minLines: 3, // minimum lines to display
            maxLines: 5, // maximum lines user can expand to
          ),

          SizedBox(height: TSizes.defaultSpace,),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
                onPressed: commentController.saveComment,
                child: Text('Create'),
            ),
          )
        ],
      ),
    );
  }
}