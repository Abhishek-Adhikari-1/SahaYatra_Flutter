import 'package:flutter/widgets.dart' show StringCharacters;

/// Takes a name or sentence as [text].
///
/// Returns the first character of each of the first three words in uppercase.
///
/// Returns an empty string if [text] is empty or contains only whitespace.
///
/// **Examples**
/// - `getInitials('Abhishek Adhikari')` returns `'AA'`.
/// - `getInitials('John Doe')` returns `'JD'`.
String getInitials(String text) {
  return text
      .trim()
      .split(RegExp(r'\s+'))
      .take(3)
      .map((word) => word.characters.take(1).toString())
      .join()
      .toUpperCase();
}
