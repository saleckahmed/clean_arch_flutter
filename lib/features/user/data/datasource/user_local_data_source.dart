import 'dart:convert';
import 'package:clean_arch/core/cache/cache_helper.dart';
import 'package:clean_arch/core/cache/cache_helper_keys.dart';
import 'package:clean_arch/core/network/api_error.dart';
import 'package:clean_arch/features/user/data/models/user_model.dart';

class UserLocalDataSource {
  final CacheHelper cache;

  UserLocalDataSource({required this.cache});
  CacheUser(UserModel? userToCache) {
    if (userToCache != null) {
      cache.saveData(
        key: CacheHelperKeys.cacheUser,
        value: json.encode(userToCache.toJson()),
      );
    } else {
      throw ApiError(message: "No internet connection");
    }
  }

  getLastUser() async {
    final jsonString = cache.getData(key: CacheHelperKeys.cacheUser);
    if (jsonString != null) {
      return Future.value(UserModel.fromJson(json.decode(jsonString)));
    } else {
      throw ApiError(message: "No internet connection");
    }
  }
}
