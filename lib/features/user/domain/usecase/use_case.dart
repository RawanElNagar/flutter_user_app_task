import 'package:dartz/dartz.dart';
import 'package:vc_task/core/error/failure.dart';
import 'package:vc_task/core/parameter/parameter.dart';
import 'package:vc_task/features/user/domain/entity/entity.dart';
import 'package:vc_task/features/user/domain/repository/repository_interface.dart';


class GetUser {
  final UserRepository repository;

  GetUser({required this.repository});

  Future<Either<Failure, UserEntity>> call({required UserParameter parameter}) {
    return repository.getUser(parameter: parameter);
  }
}