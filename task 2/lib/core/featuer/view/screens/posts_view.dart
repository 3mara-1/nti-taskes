import 'package:flutter/material.dart';
import 'package:learn3/core/featuer/repositories/posts/post_api.dart';
import 'package:learn3/core/featuer/view_model/post_view_model.dart';
import 'package:learn3/core/featuer/view_model/posts_view_model.dart';

class PostsView extends StatefulWidget {
  const PostsView({super.key});

  @override
  State<PostsView> createState() => _PostsViewState();
}

class _PostsViewState extends State<PostsView> {
  final posts = PostsViewModel(postsRepository: PostApi());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(posts.title), centerTitle: true),
      body: Center(
        child: FutureBuilder<List<PostViewModel>>(
          future: posts.fetchAllPots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Text('No posts available');
            }

            final postList = snapshot.data;
            return ListView.builder(
              itemCount: postList?.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(postList![index].title ?? 'No Title'),
                );
              },
            );


          },
        ),
      ),
    );
  }
}
