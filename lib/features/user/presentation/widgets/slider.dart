import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vc_task/features/user/presentation/cubit/cubit.dart';
import 'package:vc_task/features/user/presentation/widgets/get_user_botton.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({super.key});

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

double id = 1;

class _CustomSearchBarState extends State<CustomSearchBar> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: id,
          onChanged: (value) {
            setState(() {
              id = value;
            });
          },
          min: 1,
          max: 10,
          divisions: 9,
          label: "${id.toInt()}",
          activeColor: Colors.deepOrangeAccent,
          inactiveColor: Colors.grey[300],
        ),
        GetUserButton(
          onPressed: () {
            BlocProvider.of<UserCubit>(context).eitherFailureOrUser(id.toInt());
          },
          color: Colors.deepOrangeAccent,
        ),
      ],
    );
  }
}
