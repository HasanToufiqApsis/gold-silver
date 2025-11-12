import 'package:flutter/material.dart';

class TruncatedText extends StatelessWidget {
  final String text;
  final int headLength;
  final int tailLength;
  final TextStyle? style;

  const TruncatedText({
    required this.text,
    this.headLength = 6,
    this.tailLength = 6,
    this.style,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final shouldTruncate = text.length > (headLength + tailLength);
    final start = text.substring(0, headLength);
    final end = text.substring(text.length - tailLength);

    return Text(
      shouldTruncate ? '$start...$end' : text,
      style: style,
      overflow: TextOverflow.visible,
    );
  }
}
