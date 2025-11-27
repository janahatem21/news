import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news/api/api_constants.dart';
import 'package:news/api/end_points.dart';
import 'package:news/model/NewsResponse.dart';
import 'package:news/model/SourceResponse.dart';

class ApiManager {

  static Future<SourceResponse> getSources({required String categoryId}) async {
    Uri url = Uri.https(
      ApiConstants.baseUrl,
      EndPoints.sourceApi,
      {
        'apiKey': ApiConstants.apiKey,
        'category' : categoryId,
      },
    );

    try {
      http.Response response = await http.get(url);
      String responseBody = response.body;

      dynamic json = jsonDecode(responseBody);
      return SourceResponse.fromJson(json);

    } catch (e) {
      rethrow;
    }
  }


  static Future<NewsResponse> getNewsBySourceId(String sourceId) async {
    Uri url = Uri.https(
      ApiConstants.baseUrl,
      EndPoints.newsApi,
      {
        'apiKey': ApiConstants.apiKey,
        'sources': sourceId,
      },
    );

    try {
      http.Response response = await http.get(url);
      String responseBody = response.body;

      dynamic json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);

    } catch (e) {
      rethrow;
    }
  }
}
