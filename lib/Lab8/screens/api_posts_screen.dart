import 'package:flutter/material.dart';

import '../models/post.dart';
import '../services/api_service.dart';

class ApiPostsScreen extends StatefulWidget {
  const ApiPostsScreen({super.key});

  @override
  State<ApiPostsScreen> createState() =>
      _ApiPostsScreenState();
}

class _ApiPostsScreenState
    extends State<ApiPostsScreen> {

  late Future<List<Post>> futurePosts;

  @override
  void initState() {
    super.initState();

    futurePosts =
        ApiService().fetchPosts();
  }

  void reload() {

    setState(() {
      futurePosts =
          ApiService().fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Lab 8 - API Posts',
        ),
      ),

      body: FutureBuilder<List<Post>>(

        future: futurePosts,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {

            return Center(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [

                  const Text(
                    'Something went wrong',
                  ),

                  const SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: reload,
                    child: const Text(
                      'Retry',
                    ),
                  ),
                ],
              ),
            );
          }

          final posts = snapshot.data!;

          return ListView.builder(

            itemCount: posts.length,

            itemBuilder: (
                context,
                index,
                ) {

              final post =
              posts[index];

              return Card(
                margin:
                const EdgeInsets.all(8),

                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(
                      '${post.id}',
                    ),
                  ),

                  title: Text(
                    post.title,
                  ),

                  subtitle: Text(
                    post.body,
                    maxLines: 2,
                    overflow:
                    TextOverflow.ellipsis,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}