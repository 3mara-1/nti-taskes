import 'package:dio/dio.dart';
import 'package:learn3/core/featuer/model/posts_model.dart';
import 'package:learn3/core/featuer/repositories/posts/post_repo.dart';

class PostApi extends PostsRepository{
  @override
  Future<List<PostsModel>> getAllPosts()async {
List<PostsModel> posts = [];
    try {
      var respons = await Dio().get(
        'https://jsonplaceholder.typicode.com/posts',
      );
      print(respons);
      var data = respons.data as List;
      posts = data.map((e) => PostsModel.fromJson(e)).toList();
    } catch (exeption) {
      print(exeption);
    }
    print(posts);
    return posts;
   }

  @override
  Future<PostsModel> getPostById(int id) {
    // TODO: implement getPostById
    throw UnimplementedError();
  }
}