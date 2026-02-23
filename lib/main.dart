import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'package:blade_hit/modules/amplify.dart';
import 'package:blade_hit/screens/login.dart';

// create local host server
final InAppLocalhostServer server = InAppLocalhostServer(
  documentRoot: "assets",
  port: 8080,
);

Future<void> main() async {
  // initialize flutter bindings
  WidgetsFlutterBinding.ensureInitialized();
  // lock screen orientation
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // configure amplify
  await configureAmplify();
  // start the localhost server
  await server.start();
  // run app
  runApp(const LoginScreen());
}
