import 'package:flutter/foundation.dart';

import '../../../local_datasource.dart';

class LocalRepository {
  static LocalRepository _instance({required HiveRepository hiveRepository}) =>
      LocalRepository._(hiveRepository: hiveRepository);

  static Future<LocalRepository> createConstructor({
    required List<HiveConfig> values,
  }) async {
    final hiveRepository =
        await HiveRepository.createConstructor(values: values);

    final instance = _instance(hiveRepository: hiveRepository);
    return instance;
  }

  LocalRepository._({required HiveRepository hiveRepository})
      : _hiveRepository = hiveRepository;

  late HiveRepository _hiveRepository;

  Future get(
    String nameBox,
    dynamic key, {
    dynamic defaultValue,
  }) async =>
      await _hiveRepository.get(
        nameBox,
        key,
        defaultValue: defaultValue,
      );

  Map<dynamic, dynamic> getAll(
    String nameBox,
  ) =>
      _hiveRepository.getAll(
        nameBox,
      );

  Future add(
    String nameBox, {
    dynamic value,
  }) async =>
      await _hiveRepository.add(nameBox, value: value);

  Future<void> put(
    String nameBox, {
    dynamic key,
    dynamic value,
  }) async =>
      await _hiveRepository.put(nameBox, key: key, value: value);

  Future delete(
    String nameBox, {
    dynamic key,
  }) async =>
      await _hiveRepository.delete(nameBox, key: key);

  Future addAll(
    String nameBox, {
    required Iterable<dynamic> values,
  }) async =>
      await _hiveRepository.addAll(nameBox, values: values);

  Future clear(String nameBox) async => await _hiveRepository.clear(nameBox);

  Future close(String nameBox) async => await _hiveRepository.close(nameBox);

  Future deleteAll(
    String nameBox, {
    required Iterable<dynamic> keys,
  }) async =>
      await _hiveRepository.deleteAll(nameBox, keys: keys);

  ValueListenable listenable(String nameBox) =>
      _hiveRepository.listenable(nameBox);
}
