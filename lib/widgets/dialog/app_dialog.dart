import 'package:flutter/material.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.content,
    this.actionText,
    this.onActionPressed,
  });

  final String title;
  final Widget content;
  final String? actionText;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      titlePadding: const EdgeInsets.only(
        top: 16,
        left: 24,
      ),
      scrollable: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: context.theme.textTheme.titleLarge?.copyWith(
                color: Colors.deepPurpleAccent,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(
                Icons.close_outlined,
                size: 22,
              ),
            ),
          ),
        ],
      ),
      content: content,
      actions: [
        ElevatedButton(
          onPressed: onActionPressed ?? () => Navigator.of(context).pop(),
          child: Text(
            actionText ?? Msg.closeText,
          ),
        ),
      ],
    );
  }
}
