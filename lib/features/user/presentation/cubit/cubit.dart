import 'package:bloc/bloc.dart';
import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';

import 'package:vc_task/core/connection/network.dart';
import 'package:vc_task/core/databases/api/dio_consumer.dart';
import 'package:vc_task/core/databases/cache/cache.dart';
import 'package:vc_task/core/parameter/parameter.dart';
import 'package:vc_task/features/user/data/datasource/user_local_data_source.dart';
import 'package:vc_task/features/user/data/datasource/user_remote_data_source.dart';
import 'package:vc_task/features/user/data/repository_impl/repository_impl.dart';
import 'package:vc_task/features/user/domain/usecase/use_case.dart';
import 'state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  Future<void> eitherFailureOrUser(int id) async {
    emit(GetUserLoading());

    final result = await GetUser(
      repository: UserRepositoryImpl(
        remoteDataSource:
            UserRemoteDataSource(api: DioConsumer(dio: Dio())),
        localDataSource:
            UserLocalDataSource(cache: CacheHelper()),
        networkInfo:
            NetworkInfoImpl(DataConnectionChecker()),
      ),
    ).call(
      parameter: UserParameter(id: id.toString()),
    );

    result.fold(
      (failure) =>
          emit(GetUserFailure(errMessage: failure.errMessage)),
      (user) =>
          emit(GetUserSuccessfully(user: user)),
    );
  }
}
