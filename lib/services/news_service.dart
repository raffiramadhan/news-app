import 'package:dio/dio.dart';
import '../models/news_model.dart';

class NewsService {
  final Dio dio = Dio();

  Future<List<NewsModel>> getNews() async {
    final response = await dio.get(
      'https://fakenews.squirro.com/news/sport',
    );

    final responseData = response.data;

    List data = responseData['news'] ?? [];

    return data.map((e) => NewsModel.fromJson(e)).toList();
  }
}