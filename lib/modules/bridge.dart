import 'dart:convert';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:blade_hit/services/api.dart';

// method to attach javascript handlers
Future<void> createBridge(InAppWebViewController controller) async {
  // handler to get data
  controller.addJavaScriptHandler(
    handlerName: "getData",
    callback: (args) async {
      return jsonEncode(data);
    },
  );
  // handler to get token
  controller.addJavaScriptHandler(
    handlerName: "getAccessToken",
    callback: (args) async {
      return (await getTokens())["accessToken"];
    },
  );
  // handler to get token
  controller.addJavaScriptHandler(
    handlerName: "showVideoAd",
    callback: (args) async {
      return "DONE";
    },
  );
}
