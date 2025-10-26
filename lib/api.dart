import 'dart:convert';
import 'package:http/http.dart' as http;
import 'artikel_model.dart';

class ApiService {
  Future<List<Article>> fetchArticle() async {
    final response = await http.get(
      Uri.parse(
        'https://newsapi.org/v2/everything?q=indonesia&sortBy=publishedAt&language=id&apiKey=3160ec1c0c8a4955a528e73ba939376f',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List articles = data['articles'];
      return articles.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat berita (${response.statusCode})');
    }
  }
}
