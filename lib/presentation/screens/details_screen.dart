import 'package:api_integration/core/constants.dart';
import 'package:api_integration/data/models/post_model.dart';
import 'package:flutter/material.dart';


class DetailsScreen extends StatelessWidget {
  final PostModel post; 

  const DetailsScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Constants.appBarColor,
        title: Text('Card ${post.id} Details',style: TextStyle(color: Constants.whiteColor,fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Title:",
              style: TextStyle(fontWeight: FontWeight.bold, color: Constants.darkBlue, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(post.title, style: const TextStyle(fontSize: 16)),
            const Divider(height: 40, thickness: 1),
            Text(
              "Content:",
              style: TextStyle(fontWeight: FontWeight.bold, color: Constants.darkBlue, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              post.body,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}