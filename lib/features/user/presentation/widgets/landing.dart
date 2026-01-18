import 'package:flutter/material.dart';

class LandingWidget extends StatelessWidget {
  const LandingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height / 5,
      decoration: const BoxDecoration(
        color: Colors.deepOrange,
        borderRadius: BorderRadiusDirectional.only(
          bottomEnd: Radius.circular(50),
          bottomStart: Radius.circular(50),
        ),
      ),

      child: const Center(
        child: Text(
          "User's Info",
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
    
  }
}
