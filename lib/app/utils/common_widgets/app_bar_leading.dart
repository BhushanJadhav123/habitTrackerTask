import 'package:flutter/material.dart';

class AppBarLeadingIcon extends StatelessWidget {
  const AppBarLeadingIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: () {
          if (View.of(context).viewInsets.bottom > 0.0) {
            /// Hideing keyboard when keyboard is open.
            FocusScope.of(context).unfocus();
            return;
          }
          Navigator.pop(context);
        },
        icon: const Icon(Icons.arrow_back));
  }
}
