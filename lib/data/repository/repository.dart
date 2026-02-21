import 'package:dio/dio.dart';

import '../characters_model.dart';

class Repository {
  Future<List<CharactersModel>> getCharactersApi() async {
    final dio = Dio();
    final response = await dio.get(
      'https://dattebayo-api.onrender.com/characters',
    );

    final List<dynamic> rawList = response.data['characters'];

    final List<CharactersModel> list = rawList
        .map((e) => CharactersModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }
}
