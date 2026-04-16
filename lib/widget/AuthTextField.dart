import 'package:flutter/material.dart';

/// AuthTextField — Asset only (no built-in icon fallback)
class AuthTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool isPassword;
  final String? prefixAsset; // icon path, ex: 'assets/icons/lock.png'
  final String? passwordEyeAsset; // eye open asset path
  final String? passwordEyeOffAsset; // eye off asset path
  final double iconSize;
  final String? Function(String?)? validator;

  const AuthTextField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.prefixAsset,
    this.passwordEyeAsset,
    this.passwordEyeOffAsset,
    this.iconSize = 22,
    this.validator,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  Widget? _buildPrefix() {
    if (widget.prefixAsset == null) return null;
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 6),
      child: Image.asset(
        widget.prefixAsset!,
        width: widget.iconSize,
        height: widget.iconSize,
        fit: BoxFit.contain,
        errorBuilder:
            (c, e, s) =>
                Container(width: widget.iconSize, height: widget.iconSize),
      ),
    );
  }

  Widget? _buildPasswordToggle() {
    if (!widget.isPassword) return null;
    final String? eyeOpen = widget.passwordEyeAsset;
    final String? eyeOff = widget.passwordEyeOffAsset;
    return InkWell(
      onTap: () => setState(() => _obscure = !_obscure),
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Image.asset(
          _obscure ? (eyeOff ?? "") : (eyeOpen ?? ""),
          width: widget.iconSize,
          height: widget.iconSize,
          fit: BoxFit.contain,
          errorBuilder:
              (c, e, s) =>
                  Container(width: widget.iconSize, height: widget.iconSize),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: Colors.black.withOpacity(.75),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: _obscure,
          validator: widget.validator,
          style: const TextStyle(fontSize: 14.5),
          decoration: InputDecoration(
            prefixIcon: _buildPrefix(),
            prefixIconConstraints: const BoxConstraints(
              minHeight: 0,
              minWidth: 0,
            ),
            suffixIcon: _buildPasswordToggle(),
          ),
        ),
      ],
    );
  }
}

/// EmailAuthTextField (asset icon required, no fallback)
class EmailAuthTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String asset; // ex: 'assets/images/pngs/email_icon.png'
  final double iconSize;
  final bool? readonly;
  final String? Function(String?)? validator;
  final bool requiredField;

  const EmailAuthTextField({
    super.key,
    required this.controller,
    required this.asset,
    this.label = 'Email Address*',
    this.iconSize = 22,
    this.readonly = false,
    this.validator,
    this.requiredField = true,
  });

  String? _defaultValidator(String? value) {
    final email = value?.trim() ?? '';

    if (requiredField && email.isEmpty) {
      return 'Email is required';
    }

    if (email.isNotEmpty) {
      final emailRegex =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]+$');

      if (!emailRegex.hasMatch(email)) {
        return 'Please enter a valid email';
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final validatorToUse = validator ?? _defaultValidator;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: Colors.black.withOpacity(.75),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.emailAddress,
          validator: validatorToUse,
          readOnly: readonly ?? false,
          enabled: !(readonly ?? false),
          autovalidateMode: AutovalidateMode.disabled,
          style:  TextStyle(fontSize: 14.5),
          decoration: InputDecoration(
            hintText: "Enter your email",
            hintStyle: TextStyle(
              color: Colors.black.withOpacity(0.4),
              fontSize: 12,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 10, right: 6),
              child: Image.asset(
                asset,
                width: iconSize,
                height: iconSize,
                fit: BoxFit.contain,
                errorBuilder:
                    (c, e, s) => Container(width: iconSize, height: iconSize),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minHeight: 0,
              minWidth: 0,
            ),
          ),
        ),
      ],
    );
  }
}

class PasswordAuthTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String lockAsset;
  final String eyeAsset;
  final String eyeOffAsset;
  final double iconSize;
  final String? Function(String?)? validator;
  final int minLength;

  const PasswordAuthTextField({
    super.key,
    required this.controller,
    required this.lockAsset,
    required this.eyeAsset,
    required this.eyeOffAsset,
    this.label = 'Password*',
    this.iconSize = 20,
    this.validator,
    this.minLength = 6,
  });

  @override
  State<PasswordAuthTextField> createState() => _PasswordAuthTextFieldState();
}

class _PasswordAuthTextFieldState extends State<PasswordAuthTextField> {
  bool _obscure = true;

  String? _defaultValidator(String? v) {
    if (v == null || v.isEmpty) return 'Password required';
    if (v.length < widget.minLength)
      return 'Altealst ${widget.minLength} characters required';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final validatorToUse = widget.validator ?? _defaultValidator;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: Colors.black.withOpacity(.75),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: _obscure,
          validator: validatorToUse,

          style: const TextStyle(fontSize: 14.5),
          decoration: InputDecoration(
            hintText: "********",
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 10, right: 6),
              child: Image.asset(
                widget.lockAsset,
                width: widget.iconSize,
                height: widget.iconSize,
                fit: BoxFit.contain,
                errorBuilder:
                    (c, e, s) => Container(
                      width: widget.iconSize,
                      height: widget.iconSize,
                    ),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minHeight: 0,
              minWidth: 0,
            ),
            suffixIcon: InkWell(
              onTap: () => setState(() => _obscure = !_obscure),
              borderRadius: BorderRadius.circular(30),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Image.asset(
                  _obscure ? widget.eyeOffAsset : widget.eyeAsset,
                  width: widget.iconSize,
                  height: widget.iconSize,
                  fit: BoxFit.contain,
                  errorBuilder:
                      (c, e, s) => Container(
                        width: widget.iconSize,
                        height: widget.iconSize,
                      ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class AssetPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String lockAsset;
  final String eyeAsset;
  final String eyeOffAsset;
  final double iconSize;
  final String? Function(String?)? validator;

  const AssetPasswordField({
    super.key,
    required this.controller,
    this.label = 'Password',
    this.lockAsset =
        'assets/images/pngs/lock_icon.png', // <-- apne asset ka sahi path rakhein
    this.eyeAsset =
        'assets/images/pngs/eye_open.png', // <-- apne asset ka sahi path rakhein
    this.eyeOffAsset =
        'assets/images/pngs/eye_slash.png', // <-- apne asset ka sahi path rakhein
    this.iconSize = 20,
    this.validator,
  });

  @override
  State<AssetPasswordField> createState() => _AssetPasswordFieldState();
}

class _AssetPasswordFieldState extends State<AssetPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscure,
      validator: widget.validator,
      style: const TextStyle(fontSize: 14.5),
      decoration: InputDecoration(
        labelText: widget.label,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 10, right: 6),
          child: Image.asset(
            widget.lockAsset,
            width: widget.iconSize,
            height: widget.iconSize,
            fit: BoxFit.contain,
            errorBuilder: (c, e, s) => const SizedBox(),
          ),
        ),
        prefixIconConstraints: BoxConstraints(
          minWidth: widget.iconSize + 16,
          minHeight: 0,
        ),
        suffixIcon: InkWell(
          onTap: () => setState(() => _obscure = !_obscure),
          borderRadius: BorderRadius.circular(30),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Image.asset(
              _obscure ? widget.eyeOffAsset : widget.eyeAsset,
              width: widget.iconSize,
              height: widget.iconSize,
              fit: BoxFit.contain,
              errorBuilder: (c, e, s) => const SizedBox(),
            ),
          ),
        ),
      ),
    );
  }
}
