import 'dart:typed_data';

import 'package:flutter/material.dart';

Widget appIconImage(Uint8List? bytes, {double? width, double? height, BoxFit fit = BoxFit.contain}) {
  if (bytes == null || bytes.isEmpty) {
    return Icon(Icons.android, size: width ?? height ?? 48);
  }
  return Image.memory(bytes, width: width, height: height, fit: fit);
}

ImageProvider? appIconProvider(Uint8List? bytes) {
  if (bytes == null || bytes.isEmpty) {
    return null;
  }
  return MemoryImage(bytes);
}
