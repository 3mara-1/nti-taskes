import 'package:learn3/core/featuer/model/posts_model.dart';

abstract class PostsRepository {

  Future<List<PostsModel>> getAllPosts();
  Future<PostsModel> getPostById(int id);
}