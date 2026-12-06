typedef Validator = String? Function(String?);

Validator compose(List<Validator> validators) {
  return (String? value) {
    for (final vFunc in validators) {
      final error = vFunc(value?.trim());

      if (error != null) return error;
    }

    return null;
  };
}

Validator requiredText({String message = "Field can't be empty"}) {
  return (String? value) {
    if (value == null || value.isEmpty) {
      return message;
    }

    return null;
  };
}

Validator minLength(int min, {String? message}) {
  return (String? value) {
    if (value == null || value.length < min) {
      return message ?? "Can't be less than $min characters";
    }

    return null;
  };
}

Validator maxLength(int max, {String? message}) {
  return (String? value) {
    if (value == null || value.length > max) {
      return message ?? "Can't be more than $max characters";
    }

    return null;
  };
}

Validator validNumber({String? message}) {
  return (String? value) {
    if (double.tryParse(value ?? "0") == null) {
      return message ?? "Looks like it's not a number";
    }

    return null;
  };
}

Validator numberRange(num min, num max, {String? message}) {
  return (String? value) {
    final parseError = validNumber()(value);
    if (parseError != null) return parseError;

    final number = double.parse(value!);

    if (number < min || number > max) {
      return message ?? "Number must be between $min and $max";
    }

    return null;
  };
}

Validator digitsOnly({String? message}) {
  return (String? value) {
    if (value != null && !RegExp(r'^\d+$').hasMatch(value)) {
      return message ?? "Looks like it's not a number";
    }

    return null;
  };
}

Validator phoneNumberValidator({String? message}) {
  return (String? value) {
    final v = value?.trim();
    if (v == null || v.isEmpty) return null;

    if (!v.startsWith('97') && !v.startsWith('98')) {
      return "Phone number must start with 97 or 9";
    }

    if (v.length < 10 || v.length > 10) {
      return "Phone number must be 10 digits";
    }

    return null;
  };
}
