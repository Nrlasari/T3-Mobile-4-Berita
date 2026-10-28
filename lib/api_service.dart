import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:t4_berita/article_model.dart';

class ApiService {
  Future<List<Article>> fetchArticles() async {
    final url = Uri.parse(
      'https://newsapi.org/v2/everything?q=tesla&from=2026-09-28&sortBy=publishedAt&apiKey=068f3e56e5414a4a9b1574feaa6f0d66',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List articles = json['articles'];

      return articles.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil berita');
    }
  }
}
