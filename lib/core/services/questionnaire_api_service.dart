import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../models/questionare_model.dart';

class QuestionnaireApiService {
  final String baseUrl =
      "https://6995bb0fb081bc23e9c44026.mockapi.io/Questionnaires";

  Future<List<QuestionnaireModel>> getQuestionnaires() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => QuestionnaireModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load questionnaires");
    }
  }
}
