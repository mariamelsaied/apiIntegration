import 'package:api_integration/core/constants.dart';
import 'package:api_integration/cubit/post_cubit.dart';
import 'package:api_integration/data/services/post_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/details_screen.dart';
import 'data/models/post_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCubit(PostService())..fetchPosts(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: Constants.home,
        routes: {
          Constants.home: (context) => const HomeScreen(),
          Constants.details: (context) {
            final post =
                ModalRoute.of(context)!.settings.arguments as PostModel;
            return DetailsScreen(post: post);
          },
        },
      ),
    );
  }
}
