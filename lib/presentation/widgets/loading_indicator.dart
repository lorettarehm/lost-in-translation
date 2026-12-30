// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';

/// Accessible loading indicator that announces itself to screen readers.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    super.key,
    this.label = 'Loading…',
    this.size = 40,
  });

  /// Screen-reader label for the progress indicator.
  final String label;

  /// Diameter of the circular indicator.
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      liveRegion: true,
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: 3,
          semanticsLabel: label,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
