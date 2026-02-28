// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ml/llm/llm_service.dart';

/// Parameters for [TranslateCommunication].
class TranslateCommunicationParams {
  const TranslateCommunicationParams({
    required this.inputText,
    this.targetStyle = CommunicationStyle.neutral,
  });

  /// Original text to improve or translate in style.
  final String inputText;

  /// Desired communication style for the output.
  final CommunicationStyle targetStyle;
}

/// Communication style targets for the LLM rewrite.
enum CommunicationStyle {
  neutral,
  formal,
  empathetic,
  assertive,
  simplified,
}

/// Use case: use the on-device LLM to translate / improve a message.
class TranslateCommunication {
  const TranslateCommunication(this._llm);

  final LLMService _llm;

  Future<String> call(TranslateCommunicationParams params) async {
    final prompt = _buildPrompt(params.inputText, params.targetStyle);
    return _llm.infer(prompt);
  }

  String _buildPrompt(String text, CommunicationStyle style) {
    final styleLabel = style.name;
    return 'Rewrite the following message in a $styleLabel communication style. '
        'Return only the rewritten text.\n\n'
        'Original: $text\n\nRewritten:';
  }
}

/// Riverpod provider for [TranslateCommunication].
final translateCommunicationProvider = Provider<TranslateCommunication>(
  (ref) => TranslateCommunication(ref.watch(llmServiceProvider)),
);
