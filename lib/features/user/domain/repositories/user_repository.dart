import 'package:clean_arch/core/network/api_error.dart';
import 'package:clean_arch/core/params/params.dart';
import 'package:clean_arch/features/user/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepository {
  Future<Either<ApiError, UserEntity>> getUser({required UserParams params});
}