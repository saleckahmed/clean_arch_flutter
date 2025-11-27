import 'package:clean_arch/core/connection/connection.dart';
import 'package:clean_arch/core/network/api_error.dart';
import 'package:clean_arch/core/params/params.dart';
import 'package:clean_arch/features/user/data/datasource/user_local_data_source.dart';
import 'package:clean_arch/features/user/data/datasource/user_remote_data_source.dart';
import 'package:clean_arch/features/user/domain/entities/user_entity.dart';
import 'package:clean_arch/features/user/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class UserRepositoryImpl extends UserRepository {
  final Connection connection;
  final UserLocalDataSource localDataSource;
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl(
    this.remoteDataSource, {
    required this.connection,
    required this.localDataSource,
  });

  @override
  Future<Either<ApiError, UserEntity>> getUser({
    required UserParams params,
  }) async {
    if (await connection.isConnected!) {
      try {
        final remoteUser = await remoteDataSource.getUser(params);
        localDataSource.CacheUser(remoteUser);
        return Right(remoteUser);
      } on DioException catch (error) {
        return Left(ApiError(message: error.toString()));
      }
    } else {
      try {
        final localUser = await localDataSource.getLastUser();
        return Right(localUser);
      } on DioException catch (error) {
        return Left(ApiError(message: error.toString()));
      }
    }
  }
}
