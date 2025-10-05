class KreglurExpression {
  static var email = RegExp(
    r"^[A-Za-z0-9](\.?[A-Za-z0-9_-]){0,}@g(oogle)?mail\.com$",
  );
  static var denySpace = RegExp(r"\s");
}
