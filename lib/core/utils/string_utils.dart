import 'package:flutter/widgets.dart' show StringCharacters;

String getInitials(String text) {
  return text
      .trim()
      .split(RegExp(r'\s+'))
      .take(3)
      .map((word) => word.characters.take(1).toString())
      .join()
      .toUpperCase();
}
