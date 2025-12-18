import 'package:dio/dio.dart';
import '../models/article.dart';

class API {
  final Dio _dio = Dio();

  Future<List<Article>> getAllArticles() async {
    try {
      final response = await _dio.get(
        'https://dummyjson.com/posts',
      );

      if (response.statusCode == 200) {
        final List data = response.data['posts'];
        return data.map((e) => Article.fromJson(e)).toList();
      }
    } catch (e) {
      print('Lỗi gọi API: $e');
    }
    return [];
  }
}
