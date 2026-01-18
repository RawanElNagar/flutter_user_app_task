import 'package:vc_task/features/user/domain/entity/entity.dart';

abstract class UserState {}

class UserInitial extends UserState {}

//LOADING STATE
class GetUserLoading extends UserState {}

//SUCCESS STATE
class GetUserSuccessfully extends UserState {
  final UserEntity user;
  GetUserSuccessfully({required this.user});
}

//ERROR STATE
class GetUserFailure extends UserState {
  final String errMessage;
  GetUserFailure({required this.errMessage});
}
