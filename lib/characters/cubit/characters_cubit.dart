import 'package:bloc/bloc.dart';
import 'package:dattebayo/data/repository/repository.dart';
import 'package:meta/meta.dart';

import '../../data/characters_model.dart';
import '../../data/hive_helper.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit() : super(CharactersInitial());

  final _hiveHelper = HiveHelper();

  Future<void> getCharacters() async {
    final cachedData = _hiveHelper.getCharacters();

    if (cachedData.isNotEmpty) {
      final cachedList = cachedData.map((e) => CharactersModel.fromJson(Map<String, dynamic>.from(e))).toList();
      emit(Success(cachedList));
    } else {
      emit(Loading(true));
    }

    try {
      final repository = Repository();
      final list = await repository.getCharactersApi();

      final rawList = list.map((e) => e.toJson()).toList();
      _hiveHelper.saveCharacters(rawList);

      emit(Success(list));
    } catch (e) {
      if (cachedData.isEmpty) {
        emit(Error('Ой-ой-ой'));
      }
    }
  }
}
