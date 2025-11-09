import 'package:flutter/material.dart';

/// Extension methods for common operations
extension ColorExtension on Color {
  /// Apply grayscale filter
  Color toGrayscale() {
    final r = (this.r * 255.0).round();
    final g = (this.g * 255.0).round();
    final b = (this.b * 255.0).round();
    final a = (this.a * 255.0).round();
    final gray = (0.299 * r + 0.587 * g + 0.114 * b).round();
    return Color.fromARGB(a, gray, gray, gray);
  }
}

extension StringExtension on String {
  /// Truncate string to max length
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
}

