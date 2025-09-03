import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Formatters {
  static final usd = NumberFormat.currency(locale: 'en_US', symbol: '\$');
  static String formatPrice(double price) {
    if (price >= 1.0) {
      return '\$${price.toStringAsFixed(2)}';
    } else {
      return '\$${price.toStringAsFixed(6)}';
    }
  }

  static String formatChange(double change) {
    final sign = change >= 0 ? '+' : '';
    return '$sign${change.toStringAsFixed(2)}%';
  }

  static Color getChangeColor(double change) {
    return change >= 0 ? Colors.green : Colors.red;
  }
}