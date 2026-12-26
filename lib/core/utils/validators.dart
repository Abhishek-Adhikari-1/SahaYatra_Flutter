typedef Validator = String? Function(String?);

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

String _normalize(String? value) => value?.trim() ?? "";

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

void _checkLength(int length) {
  if (length < 0) {
    throw ArgumentError("Length cannot be negative");
  }
}

Validator requiredText({String message = "Field can't be empty"}) {
  return (String? value) {
    if (_normalize(value).isEmpty) {
      return message;
    }

    return null;
  };
}

Validator minLength(int min, {String? message}) {
  _checkLength(min);

  return _rule(
    (value) => value.length >= min,
    message ?? "Can't be less than $min characters",
  );
}

Validator maxLength(int max, {String? message}) {
  _checkLength(max);

  return _rule(
    (value) => value.length <= max,
    message ?? "Can't be more than $max characters",
  );
}

Validator exactLength(int length, {String? message}) {
  _checkLength(length);

  return _rule(
    (value) => value.length == length,
    message ?? "Must be exactly $length characters",
  );
}

Validator validNumber({String? message}) {
  return _numberRule(
    (number) => true,
    message: message ?? "Looks like it's not a number",
    invalidNumberMessage: message ?? "Looks like it's not a number",
  );
}

Validator numberRange(num min, num max, {String? message}) {
  if (!min.isFinite || !max.isFinite || min > max) {
    throw ArgumentError("Invalid number range");
  }

  return _numberRule(
    (number) => number >= min && number <= max,
    message: message ?? "Number must be between $min and $max",
  );
}

Validator digitsOnly({String? message}) {
  return matchesPattern(
    RegExp(r'[0-9]+'),
    message: message ?? "Only digits are allowed",
  );
}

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
