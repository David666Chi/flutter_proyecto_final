import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final ShapeBorder shape;
  final IconData iconData;
  final VoidCallback? onPressed;
  final bool enableFeedback;

  const CustomFloatingActionButton({
    super.key,
    this.shape = const StadiumBorder(),
    required this.iconData,
    this.onPressed,
    this.enableFeedback = true,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: shape,
      onPressed: onPressed,
      enableFeedback: enableFeedback,
      child: Icon(iconData),
    );
  }
}
