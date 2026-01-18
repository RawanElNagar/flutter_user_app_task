import 'package:dartz/dartz.dart';
import 'package:vc_task/core/connection/network.dart';
import 'package:vc_task/core/error/exception.dart';
import 'package:vc_task/core/error/failure.dart';
import 'package:vc_task/core/parameter/parameter.dart';
import 'package:vc_task/features/user/data/datasource/user_local_data_source.dart';
import 'package:vc_task/features/user/data/datasource/user_remote_data_source.dart';
import 'package:vc_task/features/user/domain/entity/entity.dart';
import 'package:vc_task/features/user/domain/repository/repository_interface.dart';

class UserRepositoryImpl extends UserRepository {
  final NetworkInfo networkInfo;
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;
  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });
  @override
  Future<Either<Failure, UserEntity>> getUser({
    required UserParameter parameter,
  }) async {
    if (await networkInfo.isConnected!) {
      try {
        final remoteUser = await remoteDataSource.getUser(parameter);
        localDataSource.cacheUser(remoteUser);
        return Right(remoteUser);
      } on ServerException catch (e) {
        return Left(Failure(errMessage: e.errorModel.errorMessage));
      }
    } else {
      try {
        final localUser = await localDataSource.getLastUser();
        return Right(localUser);
      } on CacheException catch (e) {
        return Left(Failure(errMessage: e.errorMessage));
      }
    }
  }
}
