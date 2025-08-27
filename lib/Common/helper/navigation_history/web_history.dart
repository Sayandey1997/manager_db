// Only compiled on web
import 'dart:js_interop' as js;
import 'package:web/web.dart' as web;

void pushHistoryState(Object data, String title, String url) {
  print("url::$url");
  web.window.history.pushState(
    data.jsify(),
    '',
    url,
  );
}
