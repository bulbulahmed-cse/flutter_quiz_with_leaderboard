import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_quiz_with_leaderboard/core/theme/test_style.dart';

class LatexTextWidget extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;

  const LatexTextWidget({
    super.key,
    required this.text,
    this.textStyle,
  });

  // Check if the text likely contains LaTeX
  bool _isLikelyLatex(String value) {
    return value.contains(r'$$') ||
        value.contains(r'\frac') ||
        value.contains(r'\int') ||
        value.contains(r'\sqrt') ||
        value.contains(r'\sum') ||
        value.contains(r'\alpha') ||
        value.contains(r'\beta');
  }

  @override
  Widget build(BuildContext context) {
    if (_isLikelyLatex(text)) {
      print("Latex detected in text: $text");
      // Split by $$ to separate normal text and LaTeX parts
      final parts = text.split(r'$$');

      List<InlineSpan> spans = [];

      for (int i = 0; i < parts.length; i++) {
        final part = parts[i].trim();
        if (part.isEmpty) continue;

        if (i % 2 == 0) {
          // Normal text
          spans.add(TextSpan(
            text: part + " ",
            style: textStyle ?? bodyTextStyle(),
          ));
        } else {
          // LaTeX text
          spans.add(WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Math.tex(
              part,
              textStyle: textStyle ?? bodyTextStyle(),
            ),
          ));
          spans.add(const TextSpan(text: " ")); // spacing after LaTeX
        }
      }

      return RichText(text: TextSpan(children: spans));
    } else {
      // Normal text only
      return Text(
        text,
        style: textStyle ?? bodyTextStyle(),
      );
    }
  }
}
