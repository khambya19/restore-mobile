final _emailRx = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
final _phoneRx = RegExp(r'^9[78]\d{8}$');

String? Function(String?) requiredField(
  String field, [
  String? Function(String)? check,
]) =>
    (v) => (v == null || v.trim().isEmpty)
    ? '$field is required'
    : check?.call(v.trim());

String? isEmail(String v) =>
    _emailRx.hasMatch(v) ? null : 'Enter a valid email';
String? isPhone(String v) =>
    _phoneRx.hasMatch(v) ? null : 'Enter a valid 10-digit number';
