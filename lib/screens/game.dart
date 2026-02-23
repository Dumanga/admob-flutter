import 'package:blade_hit/modules/bridge.dart';
import 'package:flutter/material.dart';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'package:blade_hit/services/api.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  Future<void> _initialize() async {
    // submit user id token
    if (await submitIdToken() == false) return;
    // get user tokens
    final userTokens = await getTokens();
    // get user details and game details
    final userDetails = await getUserDetails();
    final gameDetails = await getGameDetails();
    // return if no details
    if (userDetails == null || gameDetails == null) return;
    // update data object
    data["USER_ID"] = userTokens["id"];
    data["USER_IMAGE"] = userDetails["UserDetails"]["picture"];
    data["HIGH_SCORE"] = gameDetails["highScore"];
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initialize(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return Scaffold(
            appBar: AppBar(toolbarHeight: 0, backgroundColor: Colors.black),
            body: Column(
              children: <Widget>[
                Expanded(
                  child: InAppWebView(
                    initialUrlRequest: URLRequest(
                      url: WebUri("http://localhost:8080/index.html"),
                    ),
                    onWebViewCreated: createBridge,
                  ),
                ),
              ],
            ),
          );
        } else {
          return Scaffold(
            appBar: AppBar(toolbarHeight: 0, backgroundColor: Colors.black),
            body: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}
