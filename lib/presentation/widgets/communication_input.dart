// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';

/// Accessible text-input widget for composing messages.
///
/// Meets WCAG 2.1 AA touch-target requirement (minimum 44 × 44 dp).
class CommunicationInput extends StatefulWidget {
  const CommunicationInput({
    super.key,
    required this.onSubmit,
    this.onChanged,
    this.placeholder = 'Type a message…',
  });

  /// Called with the trimmed text when the user submits.
  final ValueChanged<String> onSubmit;

  /// Called on every keystroke for real-time analysis (e.g. sentiment).
  final ValueChanged<String>? onChanged;

  /// Placeholder label shown when the field is empty.
  final String placeholder;

  @override
  State<CommunicationInput> createState() => _CommunicationInputState();
}

class _CommunicationInputState extends State<CommunicationInput> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final hasText = _controller.text.trim().isNotEmpty;
      if (hasText != _hasText) setState(() => _hasText = hasText);
      widget.onChanged?.call(_controller.text);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSubmit(text);
    _controller.clear();
    setState(() => _hasText = false);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Semantics(
                label: widget.placeholder,
                child: TextField(
                  controller: _controller,
                  minLines: 1,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: widget.placeholder,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                  onSubmitted: (_) => _submit(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Semantics(
              button: true,
              label: 'Send message',
              child: SizedBox(
                width: 48,
                height: 48,
                child: FloatingActionButton.small(
                  onPressed: _hasText ? _submit : null,
                  tooltip: 'Send',
                  child: const Icon(Icons.send_rounded),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
