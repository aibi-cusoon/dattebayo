import 'package:bloc/bloc.dart';
import 'package:dattebayo/data/repository/repository.dart';
import 'package:meta/meta.dart';

import '../../data/characters_model.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit() : super(CharactersInitial());

  Future<void> getCharacters() async {
    emit(Loading(true));
    final repository = Repository();
    final list = await repository.getCharactersApi();
    emit(Success(list));
  }
}
