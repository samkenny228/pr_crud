import 'package:default_theme/features/authentication/screens/mainPage/widget/commentDisplay.dart';
import 'package:default_theme/features/authentication/screens/mainPage/widget/commentForm.dart';
import 'package:flutter/material.dart';
import '../../../../utils/contants/size.dart';

class Create extends StatelessWidget {
  const Create({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        leadingWidth: 300,
        leading: Padding(
          padding: EdgeInsetsGeometry.only(left: TSizes.defaultSpace),
          child: Text(
              'Create Comment',
            style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: TSizes.defaultSpace, right:  TSizes.defaultSpace, top: TSizes.defaultSpace, bottom: TSizes.defaultSpace),
              child: Column(
                children: [
                  CommentForm(),
        
                  SizedBox(height: TSizes.defaultSpace,),
        
                  CommentDisplay(),
        
                ],
              ),
            ),
        
          ],
        ),
      ),
    );
  }
}


