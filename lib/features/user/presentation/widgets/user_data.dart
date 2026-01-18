import 'package:flutter/material.dart';
import 'package:vc_task/features/user/domain/entity/entity.dart';


class UserData extends StatelessWidget {
  const UserData({super.key, required this.user});
  final UserEntity user;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.person),
          iconColor: Colors.deepOrange,
          title: Text(user.name),
        ),
        ListTile(
          leading: const Icon(Icons.email),
          iconColor: Colors.deepOrange,
          title: Text(user.email),
        ),
      ],
    );
  }
}