import 'package:dio/dio.dart';
import 'package:learn3/core/featuer/model/posts_model.dart';
import 'package:learn3/core/featuer/repositories/posts/post_api.dart';
import 'package:learn3/core/featuer/repositories/posts/post_repo.dart';
import 'package:learn3/core/featuer/view_model/post_view_model.dart';

class PostsViewModel {
  String title = 'All posts';
  PostsRepository? postsRepository;
  PostsViewModel({this.postsRepository});

  Future<List<PostViewModel>> fetchAllPots() async {
    List<PostsModel> list = await postsRepository!.getAllPosts();
    return list.map((post) => PostViewModel(postModel: post)).toList();
  }
}
