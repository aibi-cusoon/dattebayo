part of 'characters_cubit.dart';

@immutable
sealed class CharactersState {}

final class CharactersInitial extends CharactersState {}

final class Success extends CharactersState {
  final List<CharactersModel> list;

  Success(this.list);
}

final class Error extends CharactersState {
  final String message;

  Error(this.message);
}

final class Loading extends CharactersState {
  final bool isLoading;

  Loading(this.isLoading);
}
