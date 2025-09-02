class PostsModel {
  int? id;
  int? userId;
  String? body;
  String? title;

  PostsModel({this.id, this.userId, this.body, this.title});
  PostsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    body = json['body'];
    title = json['title'];
  }
  Map<String, dynamic> toJson() {
    return {'id': id, 'userId': userId, 'body': body, 'title': title};
  }
}
