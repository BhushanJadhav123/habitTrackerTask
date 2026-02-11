import 'package:flutter/material.dart';

class _Button extends StatelessWidget {
  const _Button({super.key, required this.onPressed, required this.title, this.buttonWidth, this.buttonHeight, this.textStyle});
  final Function() onPressed;
  final String title;

  final double? buttonWidth;

  final double? buttonHeight;
  final TextStyle? textStyle;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: Theme.of(context).elevatedButtonTheme.style?.copyWith(minimumSize: WidgetStateProperty.all(Size(buttonWidth ?? 10, buttonHeight ?? 30))),
      child: Text(title, style: textStyle),
    );
  }
}

/// Delete Button widget.
class DeleteButtonWidget extends StatelessWidget {
  const DeleteButtonWidget({super.key, required this.deleteOnPress});
  final Function() deleteOnPress;

  @override
  Widget build(BuildContext context) {
    return _Button(onPressed: deleteOnPress, title: "Delete");
  }
}

/// Save Button for saving todo.
class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({super.key, required this.onPress, this.buttonText = "Save"});
  final Function() onPress;

  final String buttonText;
  @override
  Widget build(BuildContext context) {
    return _Button(buttonWidth: MediaQuery.of(context).size.width * 0.8, onPressed: onPress, title: buttonText, buttonHeight: 44);
  }
}
