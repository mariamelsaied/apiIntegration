import 'package:api_integration/data/models/post_model.dart';
import 'package:api_integration/data/services/post_services.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostService postService;
  PostCubit(this.postService) : super(PostInitial());

  Future<void> fetchPosts() async {
    emit(PostLoading());
    try {
      final List<PostModel> posts = await postService.getPosts();
      emit(PostLoaded(posts));
    } catch (e) {
      emit(postFailure(e.toString()));
    }
  }
}
