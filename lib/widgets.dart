import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const kPrimary = Color(0xFF34736C);
const kBackground = Color(0xFFF8F7F4);
const kText = Color(0xFF111827);
const kGrey = Color(0xFF6B7280);
const kBorder = Color(0xFFD9DEE3);

final _emailRx = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
final _phoneRx = RegExp(r'^9[78]\d{8}$');

String? Function(String?) requiredField(String field, [String? Function(String)? check]) =>
    (v) => (v == null || v.trim().isEmpty) ? '$field is required' : check?.call(v.trim());

String? isEmail(String v) => _emailRx.hasMatch(v) ? null : 'Enter a valid email';
String? isPhone(String v) => _phoneRx.hasMatch(v) ? null : 'Enter a valid 10-digit number';

class Logo extends StatelessWidget {
  const Logo({super.key, this.size = 60, this.white = false});
  final double size;
  final bool white;

  @override
  Widget build(BuildContext context) {
    final main = white ? Colors.white : kPrimary;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: main, borderRadius: BorderRadius.circular(size / 4)),
        child: Text('R',
            style: TextStyle(color: white ? kPrimary : Colors.white, fontSize: size * .55, fontWeight: FontWeight.w800)),
      ),
      SizedBox(width: size / 5),
      Text('ReStore', style: TextStyle(color: main, fontSize: size * .58, fontWeight: FontWeight.w700)),
    ]);
  }
}

class AppField extends StatefulWidget {
  const AppField(this.label, {super.key, this.controller, this.hint, this.icon, this.prefix,
      this.password = false, this.keyboard, this.validator, this.formatters});

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final IconData? icon;
  final Widget? prefix;
  final bool password;
  final TextInputType? keyboard;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? formatters;

  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  late bool _hidden = widget.password;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text.rich(
          TextSpan(text: widget.label, children: const [
            TextSpan(text: ' *', style: TextStyle(color: Colors.red)),
          ]),
          style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF4B5563)),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          obscureText: _hidden,
          obscuringCharacter: '•',
          keyboardType: widget.keyboard,
          validator: widget.validator,
          inputFormatters: widget.formatters,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            hintText: widget.hint,
            prefixIcon: widget.prefix ?? (widget.icon == null ? null : Icon(widget.icon)),
            suffixIcon: widget.password
                ? IconButton(
                    icon: Icon(_hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                    onPressed: () => setState(() => _hidden = !_hidden),
                  )
                : null,
          ),
        ),
      ]),
    );
  }
}

Widget linkRow(String prompt, String link, VoidCallback onTap) => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(prompt, style: const TextStyle(fontSize: 16, color: kGrey)),
        TextButton(
          onPressed: onTap,
          child: Text(link, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        ),
      ],
    );