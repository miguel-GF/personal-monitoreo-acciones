import 'dart:convert';

String repairMojibake(String value) {
  if (!value.contains('\u00C3') && !value.contains('\u00C2')) return value;
  try {
    return utf8.decode(latin1.encode(value));
  } on FormatException {
    return value;
  }
}
