import 'package:clean_arch/core/network/api_error.dart';
import 'package:clean_arch/core/params/params.dart';
import 'package:clean_arch/features/user/domain/entities/user_entity.dart';
import 'package:clean_arch/features/user/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetUser {
  final UserRepository userRepository;

  GetUser({required this.userRepository});
  Future<Either<ApiError, UserEntity>> call({required UserParams params}) {
    return userRepository.getUser(params: params);
  }
}
