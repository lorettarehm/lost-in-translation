// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection.dart';
import '../../core/errors/failures.dart';
import '../entities/message.dart';
import '../repositories/message_repository.dart';

/// Parameters for the [SendMessage] use case.
class SendMessageParams {
  const SendMessageParams({
    required this.message,
  });

  /// The message to persist.
  final Message message;
}

/// Use case: persist a new user message and return it.
///
/// Returns a [Message] on success or throws a [Failure]-wrapped exception.
class SendMessage {
  const SendMessage(this._repository);

  final MessageRepository _repository;

  Future<Message> call(SendMessageParams params) async {
    if (params.message.content.trim().isEmpty) {
      throw const ValidationFailure(message: 'Message content cannot be empty');
    }
    return _repository.addMessage(params.message);
  }
}

/// Riverpod provider for the [SendMessage] use case.
final sendMessageProvider = Provider<SendMessage>(
  (ref) => SendMessage(ref.watch(messageRepositoryProvider)),
);
