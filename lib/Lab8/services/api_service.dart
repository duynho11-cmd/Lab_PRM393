import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/post.dart';

class ApiService {

  static const String url =
      'https://jsonplaceholder.typicode.com/posts';

  Future<List<Post>> fetchPosts() async {

    final response =
    await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final List<dynamic> jsonData =
      json.decode(response.body);

      return jsonData
          .map(
            (item) => Post.fromJson(item),
      )
          .toList();
    }

    throw Exception(
      'Failed to load posts',
    );
  }
}