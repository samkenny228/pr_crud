import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../../utils/contants/colors.dart';
import '../../../../../utils/contants/size.dart';
import '../../../controllers/commentDeleteController.dart';
import '../../../controllers/commentReadController.dart';
import 'commentEditBottomSheet.dart';

class CommentDisplay extends StatelessWidget {
  const CommentDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CommentReadController();
    final deleteController = CommentDeleteController();


    return StreamBuilder<QuerySnapshot>(
      stream: controller.getComments(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No comments yet"));
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            var doc = snapshot.data!.docs[index];
            var name = doc['name'];
            var comment = doc['comment'];

            return Padding(
              padding: const EdgeInsets.only(bottom: TSizes.spaceBtwItems),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: TColors.softGrey,
                  borderRadius: BorderRadius.circular(TSizes.cardRadiusMd),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + icons
                    Padding(
                      padding: const EdgeInsets.all(TSizes.spaceBtwItems / 1.2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showCommentEditBottomSheet(
                                    context,
                                    doc.id,
                                    doc['name'],
                                    doc['comment'],
                                  );
                                },
                                child: Icon(Iconsax.edit),
                              ),
                              SizedBox(width: TSizes.spaceBtwItems),
                              GestureDetector(
                                onTap: () {
                                  deleteController.deleteComment(doc.id);
                                },
                                child: Icon(Iconsax.trash, color: TColors.warning),
                              ),

                            ],
                          )
                        ],
                      ),
                    ),

                    Divider(color: TColors.darkerGrey),

                    // Comment text
                    Padding(
                      padding: const EdgeInsets.all(TSizes.spaceBtwItems / 1.2),
                      child: Text(
                        comment,
                        style: Theme.of(context).textTheme.bodyMedium,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
