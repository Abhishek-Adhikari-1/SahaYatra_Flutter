/// Takes a nullable text value and returns an error message or `null` on success.
///
/// **Example**
/// - `final Validator check = digitsOnly();`
typedef Validator = String? Function(String?);

/// Takes a list of `[validators]` and returns a single validator.
///
/// Runs the validators in order on trimmed input, treating `null` as empty.
/// Returns the first error message or `null` if every check passes.
///
/// **Examples**
/// - `compose([requiredText(), digitsOnly()])('42')` returns `null`.
/// - `compose([requiredText(), digitsOnly()])(' ')` returns `"Field can't be empty"`.
Validator compose(List<Validator> validators) {
  return (String? value) {
    final text = _normalize(value);

    for (final vFunc in validators) {
      final error = vFunc(text);

      if (error != null) return error;
    }

    return null;
  };
}

/// Returns `[value]` without surrounding whitespace, or `''` for `null`.
String _normalize(String? value) => value?.trim() ?? "";

/// Takes a text check `[isValid]` and its error `[message]`.
///
/// Returns a validator that skips empty input and returns `[message]` when
/// the trimmed text fails the check. Otherwise, it returns `null`.
Validator _rule(
  bool Function(String) isValid,
  String message,
) {
  return (String? value) {
    final text = _normalize(value);

    if (text.isEmpty) {
      return null;
    }

    if (!isValid(text)) {
      return message;
    }

    return null;
  };
}

/// Takes a numeric check `[isValid]` and returns a validator for optional input.
///
/// Returns `[invalidNumberMessage]` for unparseable or non-finite values,
///
/// `[message]` for numbers that fail the check, and `null` for empty or valid input.
Validator _numberRule(
  bool Function(double) isValid, {
  required String message,
  String invalidNumberMessage = "Enter a valid number",
}) {
  return (String? value) {
    final text = _normalize(value);

    if (text.isEmpty) return null;

    final number = double.tryParse(text);

    if (number == null || !number.isFinite) {
      return invalidNumberMessage;
    }

    return isValid(number) ? null : message;
  };
}

/// Takes a regular expression `[pattern]` and an optional error `[message]`.
///
/// Returns a validator that accepts empty input or a match covering the
/// entire trimmed value. The validator returns `[message]` for any other input.
///
/// **Examples**
/// - `matchesPattern(RegExp(r'[A-Z]+'))('ABC')` returns `null`.
/// - `matchesPattern(RegExp(r'[A-Z]+'))('ABC1')` returns `'Invalid format'`.
Validator matchesPattern(
  RegExp pattern, {
  String message = "Invalid format",
}) {
  return _rule(
    (value) {
      final match = pattern.matchAsPrefix(value);

      return match != null && match.end == value.length;
    },
    message,
  );
}

/// Takes a list of allowed `[prefixes]` and an optional error `[message]`.
///
/// Returns a validator that accepts empty input or trimmed text starting
/// with any allowed prefix. Matching is case-sensitive.
///
/// Throws `[ArgumentError]` if the list is empty or contains an empty prefix.
///
/// **Examples**
/// - `startsWithAny(['97', '98'])('9812')` returns `null`.
/// - `startsWithAny(['97', '98'])('9612')` returns `'Must start with 97 or 98'`.
Validator startsWithAny(
  List<String> prefixes, {
  String? message,
}) {
  if (prefixes.isEmpty || prefixes.any((p) => p.isEmpty)) {
    throw ArgumentError("Invalid prefixes");
  }

  final allowed = List<String>.unmodifiable(prefixes);

  return _rule(
    (value) => allowed.any(
      (prefix) => value.startsWith(prefix),
    ),
    message ?? "Must start with ${allowed.join(' or ')}",
  );
}

/// Throws `[ArgumentError]` if `[length]` is negative.
void _checkLength(int length) {
  if (length < 0) {
    throw ArgumentError("Length cannot be negative");
  }
}

/// Takes an optional error `[message]` and returns a validator for required text.
///
/// The validator returns `[message]` for null, empty or whitespace-only input.
/// Otherwise, it returns `null`.
///
/// **Examples**
/// - `requiredText()('Aarav')` returns `null`.
/// - `requiredText(message: 'Enter a name')(' ')` returns `'Enter a name'`.
Validator requiredText({String message = "Field can't be empty"}) {
  return (String? value) {
    if (_normalize(value).isEmpty) {
      return message;
    }

    return null;
  };
}

/// Takes a minimum length `[min]` and an optional error `[message]`.
///
/// Returns a validator that skips empty input and reports an error when
/// the trimmed text is shorter than `[min]`. Throws `[ArgumentError]` for negative `[min]`.
///
/// **Examples**
/// - `minLength(3)('ABC')` returns `null`.
/// - `minLength(3, message: 'Too short')('AB')` returns `'Too short'`.
Validator minLength(int min, {String? message}) {
  _checkLength(min);

  return _rule(
    (value) => value.length >= min,
    message ?? "Can't be less than $min characters",
  );
}

/// Takes a maximum length `[max]` and an optional error `[message]`.
///
/// Returns a validator that skips empty input and reports an error when
/// the trimmed text is longer than `[max]`. Throws `[ArgumentError]` for negative `[max]`.
///
/// **Examples**
/// - `maxLength(3)('ABC')` returns `null`.
/// - `maxLength(3, message: 'Too long')('ABCD')` returns `'Too long'`.
Validator maxLength(int max, {String? message}) {
  _checkLength(max);

  return _rule(
    (value) => value.length <= max,
    message ?? "Can't be more than $max characters",
  );
}

/// Takes an exact `[length]` and an optional error `[message]`.
///
/// Returns a validator that skips empty input and checks the length of
/// trimmed text. Throws `[ArgumentError]` if `[length]` is negative.
///
/// **Examples**
/// - `exactLength(6)('123456')` returns `null`.
/// - `exactLength(6)('123')` returns `'Must be exactly 6 characters'`.
Validator exactLength(int length, {String? message}) {
  _checkLength(length);

  return _rule(
    (value) => value.length == length,
    message ?? "Must be exactly $length characters",
  );
}

/// Takes an optional error `[message]` and returns a numeric validator.
///
/// The validator returns `null` for empty input or a finite number.
/// It rejects invalid numbers, `NaN` and infinity.
///
/// **Examples**
/// - `validNumber()('-2.5')` returns `null`.
/// - `validNumber(message: 'Invalid number')('NaN')` returns `'Invalid number'`.
Validator validNumber({String? message}) {
  return _numberRule(
    (number) => true,
    message: message ?? "Looks like it's not a number",
    invalidNumberMessage: message ?? "Looks like it's not a number",
  );
}

/// Takes inclusive bounds `[min]` and `[max]` and an optional range error `[message]`.
///
/// Returns a validator that accepts empty input or a number within the range.
/// Invalid numeric input returns `'Enter a valid number'`.
///
/// Throws `[ArgumentError]` if either bound is non-finite or `[min]` exceeds `[max]`.
///
/// **Examples**
/// - `numberRange(1, 10)('10')` returns `null`.
/// - `numberRange(1, 10)('11')` returns `'Number must be between 1 and 10'`.
Validator numberRange(num min, num max, {String? message}) {
  if (!min.isFinite || !max.isFinite || min > max) {
    throw ArgumentError("Invalid number range");
  }

  return _numberRule(
    (number) => number >= min && number <= max,
    message: message ?? "Number must be between $min and $max",
  );
}

/// Takes an optional error `[message]` and returns a digits-only validator.
///
/// The validator returns `null` if the trimmed input is empty or contains
/// only digits from 0 to 9. Otherwise, it returns an error message.
///
/// **Examples**
/// - `digitsOnly()('0123')` returns `null`.
/// - `digitsOnly()('12A')` returns `'Only digits are allowed'`.
Validator digitsOnly({String? message}) {
  return matchesPattern(
    RegExp(r'[0-9]+'),
    message: message ?? "Only digits are allowed",
  );
}

/// Takes an optional `[message]` to use for all phone number errors.
///
/// Returns a validator that accepts 10 digits starting with 97 or 98.
/// Empty input returns `null`. Use `[requiredText]` first to require a number.
///
/// **Examples**
/// - `phoneNumberValidator()('9812345678')` returns `null`.
/// - `phoneNumberValidator()('9812')` returns `'Phone number must be 10 digits'`.
Validator phoneNumberValidator({String? message}) {
  return compose([
    digitsOnly(
      message: message ?? "Phone number must contain only digits",
    ),
    startsWithAny(
      ["97", "98"],
      message: message ?? "Phone number must start with 97 or 98",
    ),
    exactLength(
      10,
      message: message ?? "Phone number must be 10 digits",
    ),
  ]);
}
