import 'package:flutter/material.dart';

import 'package:amplify_authenticator/amplify_authenticator.dart';

import 'package:blade_hit/screens/game.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Authenticator(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        builder: Authenticator.builder(),
        home: const GameScreen(),
      ),
    );
  }
}
