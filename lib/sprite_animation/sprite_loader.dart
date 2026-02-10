import 'dart:ui' as ui;
import 'dart:async';
import 'package:flutter/services.dart';

Future<ui.Image> loadSprite(String asset) async {
  final data = await rootBundle.load(asset);
  final bytes = data.buffer.asUint8List();

  final completer = Completer<ui.Image>();
  ui.decodeImageFromList(bytes, (ui.Image img) {
    completer.complete(img);
  });

  return completer.future;
}
