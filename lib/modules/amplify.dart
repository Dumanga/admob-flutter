import 'package:flutter/services.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

// method to configure amplify
Future<void> configureAmplify() async {
  // load configuration data
  final config = await rootBundle.loadString("lib/configs/amplify.json");
  // add amplify auth plugin
  await Amplify.addPlugin(AmplifyAuthCognito());
  // configure amplify
  await Amplify.configure(config);
}
