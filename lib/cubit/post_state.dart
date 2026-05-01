part of 'post_cubit.dart';

@immutable
sealed class PostState {}

final class PostInitial extends PostState {}

final class PostLoading extends PostState {}

class PostLoaded extends PostState{
  final List<PostModel> posts;
  PostLoaded(this.posts);
}
class postFailure extends PostState{
  final message;
  postFailure(this.message);
}

