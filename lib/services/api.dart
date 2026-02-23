import 'dart:convert';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

import 'package:http/http.dart' as http;

// api base url
const base = "https://oq2efamrc5.execute-api.ap-southeast-1.amazonaws.com/dev";

// game id
const gameId = "0UyBBZ001SrfKT3NcdQQ3rWLQi38nN7X";

// current user data
Map<String, Object?> data = {
  "USER_ID": null,
  "USER_IMAGE": null,
  "HIGH_SCORE": 0,
};

// method to get tokens
Future<Map<String, String>> getTokens() async {
  // get cognito plugin
  final plugin = Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
  // fetch auth session
  final session = await plugin.fetchAuthSession();
  // return tokens if available
  return {
    "id": session.userPoolTokensResult.value.username,
    "picture": session.userPoolTokensResult.value.idToken.picture ?? "",
    "idToken": session.userPoolTokensResult.value.idToken.raw,
    "accessToken": session.userPoolTokensResult.value.accessToken.raw,
  };
}

// method to get request headers
Future<Map<String, String>> getHeaders() async {
  return {
    "Authorization": (await getTokens())["accessToken"] ?? "NULL",
    "Content-Type": "application/json",
  };
}

// method to submit id token
Future<bool> submitIdToken() async {
  // submit id token
  final response = await http.post(
    Uri.parse("$base/users/me/details"),
    headers: await getHeaders(),
    body: jsonEncode({"idToken": (await getTokens())["idToken"] ?? ""}),
  );
  // return success status
  return response.statusCode == 200;
}

// method to get user details
Future<dynamic> getUserDetails() async {
  // request user details
  final response = await http.get(
    Uri.parse("$base/users/me/details"),
    headers: await getHeaders(),
  );
  // check response status code
  if (response.statusCode == 200) {
    // return decoded data
    return jsonDecode(response.body);
  }
  // return null on fail
  return null;
}

// method to get game details
Future<dynamic> getGameDetails() async {
  // request game details
  final response = await http.get(
    Uri.parse("$base/games/$gameId"),
    headers: await getHeaders(),
  );
  // check response status code
  if (response.statusCode == 200) {
    // return decoded data
    return jsonDecode(response.body);
  }
  // return null on fail
  return null;
}
