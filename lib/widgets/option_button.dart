import 'package:flutter/material.dart';

/// Visual state of an answer option.
enum OptionState { idle, correct, wrong, dimmed }

/// Large answer button. Uses colour AND an icon so it works without colour vision.
class OptionButton extends StatelessWidget {
  const OptionButton({
    super.key,
    required this.label,
    required this.state,
    required this.onTap,
  });

  final String label;
  final OptionState state;
  final VoidCallback? onTap; // null = locked

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Color background = Colors.white;
    Color border = scheme.outline;
    Color foreground = Colors.black87;
    IconData? icon;

    switch (state) {
      case OptionState.idle:
        break;
      case OptionState.correct:
        background = const Color(0xFFE3F5E8);
        border = const Color(0xFF1B7F3B);
        foreground = const Color(0xFF0B4F23);
        icon = Icons.check_circle;
        break;
      case OptionState.wrong:
        background = const Color(0xFFFDE7E9);
        border = const Color(0xFFC62828);
        foreground = const Color(0xFF7F1010);
        icon = Icons.cancel;
        break;
      case OptionState.dimmed:
        border = scheme.outlineVariant;
        foreground = Colors.black45;
        break;
    }

    return Material(
      color: background,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: border, width: 2),
      ),
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: foreground,
                    ),
                  ),
                ),
                if (icon != null) Icon(icon, color: foreground, size: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}