import 'package:flutter/material.dart';

enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String labelText;
  final String hintText;
  final Widget prefixIcon;
  final TextEditingController controller;
  final TextEditingController? passwordController; // Для проверки подтверждения пароля

  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.passwordController,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hidePassword = true;

  String? _validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Поле не может быть пустым";
    }

    switch (widget.inputType) {
      case InputFieldType.name:
        // Только буквы (рус/англ) и пробелы
        final regName = RegExp(r'^[a-zA-Zа-яА-Я\s]+$');
        if (!regName.hasMatch(value)) {
          return "Имя может содержать только буквы и пробелы";
        }
        break;
      case InputFieldType.email:
        // Корректный формат email (текст @ текст . домен)
        final regEmail = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
        if (!regEmail.hasMatch(value)) {
          return "Введите корректный Email";
        }
        break;
      case InputFieldType.password:
        // Не менее 6 символов, содержит буквы, цифры и символы (+, _, -)
        final regPass = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[+_-]).{6,}$');
        if (!regPass.hasMatch(value)) {
          return "Пароль от 6 символов, должен содержать буквы, цифры и (+, _, -)";
        }
        break;
      case InputFieldType.confirmPassword:
        if (widget.passwordController != null && value != widget.passwordController!.text) {
          return "Пароли не совпадают";
        }
        break;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.inputType == InputFieldType.password ||
        widget.inputType == InputFieldType.confirmPassword;

    return TextFormField(
      controller: widget.controller,
      obscureText: isPassword && _hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      style: const TextStyle(
        color: Color(0xFF192252),
        fontWeight: FontWeight.w400,
      ),
      validator: _validator,
      decoration: InputDecoration(
        labelText: widget.labelText,
        labelStyle: const TextStyle(
          color: Color(0xFF424F7B),
          fontSize: 16,
        ),
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  _hidePassword ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() => _hidePassword = !_hidePassword);
                },
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFF424F7B),
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFF424F7B),
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}