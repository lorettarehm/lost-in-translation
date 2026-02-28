// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';

/// Accessible message bubble widget.
///
/// Includes [Semantics] so that screen readers announce both the content
/// and whether the message came from the user or the assistant.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.content,
    required this.isUser,
    this.sentimentLabel,
    this.timestamp,
  });

  /// The plain-text message content.
  final String content;

  /// `true` if the message was authored by the local user.
  final bool isUser;

  /// Optional sentiment label for screen-reader announcement.
  final String? sentimentLabel;

  /// When the message was created.
  final DateTime? timestamp;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bgColor =
        isUser ? colorScheme.primaryContainer : colorScheme.surfaceContainerHighest;
    final fgColor =
        isUser ? colorScheme.onPrimaryContainer : colorScheme.onSurface;

    final semanticLabel = StringBuffer();
    semanticLabel.write(isUser ? 'You said: ' : 'Assistant said: ');
    semanticLabel.write(content);
    if (sentimentLabel != null) {
      semanticLabel.write('. Detected emotion: $sentimentLabel');
    }

    return Padding(
      padding: EdgeInsets.only(
        top: 4,
        bottom: 4,
        left: isUser ? 48 : 8,
        right: isUser ? 8 : 48,
      ),
      child: Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Semantics(
          label: semanticLabel.toString(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isUser ? 16 : 4),
                bottomRight: Radius.circular(isUser ? 4 : 16),
              ),
            ),
            child: Column(
              crossAxisAlignment:
                  isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Text(
                  content,
                  style: TextStyle(color: fgColor, fontSize: 16),
                ),
                if (timestamp != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(timestamp!),
                    style: TextStyle(
                      color: fgColor.withOpacity(0.6),
                      fontSize: 11,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
