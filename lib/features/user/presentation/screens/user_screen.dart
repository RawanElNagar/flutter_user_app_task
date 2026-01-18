import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:vc_task/features/user/presentation/cubit/cubit.dart';
import 'package:vc_task/features/user/presentation/cubit/state.dart';
import 'package:vc_task/features/user/presentation/widgets/landing.dart';
import 'package:vc_task/features/user/presentation/widgets/slider.dart';
import 'package:vc_task/features/user/presentation/widgets/user_data.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit, UserState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is GetUserLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is GetUserFailure) {
          return Scaffold(
            body: Center(child: Text(state.errMessage)),
          );
        }

        if (state is GetUserSuccessfully) {
          return Scaffold(
            body: ListView(
              children: [
                const LandingWidget(),
                UserData(user: state.user),
                const CustomSearchBar(),
              ],
            ),
          );
        }

        return const Scaffold(
          body: SizedBox(),
        );
      },
    );
  }
}
