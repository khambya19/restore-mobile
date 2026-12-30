import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

class AppField extends StatefulWidget {
  const AppField(
    this.label, {
    super.key,
    this.controller,
    this.hint,
    this.icon,
    this.prefix,
    this.password = false,
    this.keyboard,
    this.validator,
    this.formatters,
  });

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: widget.label,
              children: const [
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: kBadge),
                ),
              ],
            ),
            style: const TextStyle(fontWeight: FontWeight.w700, color: kText),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: widget.controller,
            obscureText: _hidden,
            keyboardType: widget.keyboard,
            validator: widget.validator,
            inputFormatters: widget.formatters,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              hintText: widget.hint,
              prefixIcon:
                  widget.prefix ??
                  (widget.icon == null ? null : Icon(widget.icon)),
              suffixIcon: widget.password
                  ? IconButton(
                      icon: Icon(
                        _hidden
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () => setState(() => _hidden = !_hidden),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
