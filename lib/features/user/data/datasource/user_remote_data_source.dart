
import 'package:vc_task/core/databases/api/api_consumer.dart';
import 'package:vc_task/core/databases/api/end_point.dart';
import 'package:vc_task/core/parameter/parameter.dart';
import 'package:vc_task/features/user/data/model/user_model.dart';

class UserRemoteDataSource {
  final ApiConsumer api;

  UserRemoteDataSource({required this.api});
  Future<UserModel> getUser(UserParameter parameter) async {
    final response = await api.get("${EndPoints.user}/${parameter.id}");
    return UserModel.fromJson(response);
  }
}