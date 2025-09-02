import 'package:learn3/core/featuer/model/posts_model.dart';

class PostViewModel {
  PostsModel? postModel;
  PostViewModel({this.postModel});
  get id => postModel?.id;
  get userId => postModel?.userId;
  get title => postModel?.title;
  get body => postModel?.body;
}
