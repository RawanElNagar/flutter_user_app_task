import 'package:dartz/dartz.dart';
import 'package:vc_task/core/error/failure.dart';
import 'package:vc_task/core/parameter/parameter.dart';
import 'package:vc_task/features/user/domain/entity/entity.dart';


abstract class UserRepository {
  Future<Either<Failure, UserEntity>> getUser({required UserParameter parameter});
} 