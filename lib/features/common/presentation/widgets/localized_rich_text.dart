// collection package didnt referenced in pubspec.yaml
// ignore: depend_on_referenced_packages
import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LocalizedRichText extends StatelessWidget {
  const LocalizedRichText(
    this.text, {
    this.namedArgs,
    this.style,
    this.maxLines,
    this.overflow,
    this.textAlign = TextAlign.start,
    super.key,
  });

  final String text;

  final TextStyle? style;
  final List<LocalizedRichTextNamedArg>? namedArgs;

  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    if (namedArgs == null) {
      return Text(
        text,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
      );
    }

    return RichText(
      text: TextSpan(
        children: getTextSpans(context),
      ),
      maxLines: maxLines,
      overflow: maxLines != 1 ? TextOverflow.clip : TextOverflow.ellipsis,
      textAlign: textAlign,
    );
  }

  List<TextSpan> getTextSpans(BuildContext context) {
    final textScaler = MediaQuery.of(context).textScaler;
    final textSpans = <TextSpan>[];
    final words = text
        .splitMapJoin(
          RegExp(r'{\w+}'),
          onMatch: (m) => '#${m[0]}#',
          onNonMatch: (m) => m,
        )
        .split('#');

    for (final word in words) {
      final regExp = RegExp(r'{\w+}');
      if (regExp.hasMatch(word)) {
        final key = word.replaceAll(RegExp('{|}'), '');
        final namedArg = namedArgs?.firstWhereOrNull((e) => e.name == key);
        textSpans.add(
          TextSpan(
            text: word.replaceAll(word, namedArg?.value ?? word),
            style: _applyTextScale(namedArg?.textStyle ?? style, textScaler),
            recognizer: namedArg?.recognizer,
          ),
        );
      } else {
        textSpans.add(
          TextSpan(
            text: word,
            style: _applyTextScale(style, textScaler),
          ),
        );
      }
    }

    return textSpans;
  }

  TextStyle? _applyTextScale(TextStyle? style, TextScaler textScaler) {
    if (style == null || style.fontSize == null) return style;

    return style.copyWith(fontSize: textScaler.scale(style.fontSize!));
  }
}

class LocalizedRichTextNamedArg {
  const LocalizedRichTextNamedArg({
    required this.name,
    required this.value,
    this.textStyle,
    this.recognizer,
  });

  final String name;
  final String value;
  final TextStyle? textStyle;
  final GestureRecognizer? recognizer;
}
