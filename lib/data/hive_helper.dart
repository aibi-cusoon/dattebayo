import 'package:hive/hive.dart';

class HiveHelper {
  final _box = Hive.box('characters_box');

  void saveCharacters(List list) {
    _box.put('characters_list', list);
  }

  List getCharacters() {
    return _box.get('characters_list') ?? [];
  }
}