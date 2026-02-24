import 'package:flutter/material.dart';


Color parseHexColor(String? hex) {
  if (hex == null || hex.isEmpty) return Colors.transparent;
  final clean = hex.replaceAll('#', '').trim();
  if (clean.length != 6) return Colors.transparent;
  return Color(int.parse('FF$clean', radix: 16));
}