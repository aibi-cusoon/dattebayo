import 'package:json_annotation/json_annotation.dart';

part 'characters_model.g.dart';

@JsonSerializable()
class CharactersModel {
  final String name;
  final List<String> images;

  CharactersModel({
    required this.name,
    required this.images,
  });

  Map<String, dynamic> toJson() => _$CharactersModelToJson(this);

  String get firstImage => images.isNotEmpty
      ? images.first
      : 'https://via.placeholder.com/150';

  factory CharactersModel.fromJson(Map<String, dynamic> json) => _$CharactersModelFromJson(json);
}