/*import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quick_diagram/constants/constants.dart';


class HighlightTextController extends TextEditingController {
  final Map<String, Color> highlightWordsAndChars;

  HighlightTextController({required this.highlightWordsAndChars});

  @override
  TextSpan buildTextSpan({required BuildContext context, TextStyle? style, required bool withComposing}) {
    List<TextSpan> spans = [];
    String text = this.text; // Get full text
    RegExp numberRegex = RegExp(r'\s(?<![a-zA-Z])\b\d+(\.\d+)?\b(?![a-zA-Z])|(?<![a-zA-Z])\B\.\d+\b(?![a-zA-Z])'); // Matches whole int and decimal number only
    RegExp quotedTextRegex = RegExp(r'"[^"]*"');
    RegExp singleQuoteRegex = RegExp(r"'[^']*'");
    RegExp wordWithDotRegex = RegExp(r'\b\w+\.\w+\b'); // Matches words with dots (e.g., "abc.def")




    int i = 0;
    while (i < text.length) {
      bool matched = false;
      // Check for quoted text first
      Match? quotedMatch = quotedTextRegex.matchAsPrefix(text.substring(i));
      if (quotedMatch != null) {
        String quotedText = quotedMatch.group(0)!;
        spans.add(TextSpan(
          text: quotedText,
          style: TextStyle(color: QueryColorConstants.color43E46, fontWeight: FontWeight.normal),
        ));
        i += quotedText.length;
        matched = true;
      }

      // Check for quoted text first
      Match? singQuotedMatch = singleQuoteRegex.matchAsPrefix(text.substring(i));
      if(!matched){
        if (singQuotedMatch != null) {
          String quotedText = singQuotedMatch.group(0)!;
          spans.add(TextSpan(
            text: quotedText,
            style: TextStyle(color: QueryColorConstants.color43E46, fontWeight: FontWeight.normal),
          ));
          i += quotedText.length;
          matched = true;
        }
      }

      // Check if the current part is a number
      if (!matched) {
        Match? numberMatch = numberRegex.matchAsPrefix(text.substring(i));

        if (numberMatch != null) {
          String number = numberMatch.group(0)!;
          spans.add(TextSpan(
            text: number,
            style: TextStyle(color: QueryColorConstants.color29BB81, fontWeight: FontWeight.normal),
          ));
          i += number.length;
          matched = true;
        }
      }

      // check for like jfjfj.kkfkf
      if (!matched) {
        Match? wordWithDotMatch = wordWithDotRegex.matchAsPrefix(text.substring(i));
        if (wordWithDotMatch != null) {
          String fullWord = wordWithDotMatch.group(0)!;
          List<String> parts = fullWord.split('.'); // Split at the dot

          spans.add(TextSpan(
            text: parts[0], // Prefix before dot
            style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontWeight: FontWeight.normal),
          ));
          spans.add(TextSpan(
            text: ".", // Dot itself
            style: style,
          ));
          spans.add(TextSpan(
            text: parts[1], // Suffix after dot
            style: TextStyle(color: QueryColorConstants.color5297E8, fontWeight: FontWeight.normal),
          ));

          i += fullWord.length;
          matched = true;
        }
      }


      // Check for word matches (handles multi-character words)
if (!matched) {
        for (var word in highlightWordsAndChars.keys) {
          if (text.substring(i).startsWith(word)) {
            spans.add(TextSpan(
              text: word,
              style: TextStyle(
                color: highlightWordsAndChars[word],
                fontWeight: FontWeight.normal,
              ),
            ));
            i += word.length;
            matched = true;
            break;
          }
        }
      }

      if (!matched) {
        for (var word in highlightWordsAndChars.keys) {
          if (text.length >= i + word.length &&
              text.substring(i, i + word.length) == word) {

            // Ensure it's not inside another word
            bool isStartValid = (i == 0 || !RegExp(r'\w').hasMatch(text[i - 1]));
            bool isEndValid = (i + word.length == text.length || !RegExp(r'\w').hasMatch(text[i + word.length]));

            if (isStartValid && isEndValid) {
              spans.add(TextSpan(
                text: word,
                style: TextStyle(
                  color: highlightWordsAndChars[word],
                  fontWeight: FontWeight.normal,
                ),
              ));
              i += word.length;
              matched = true;
              break;
            }
          }
        }
      }

      // If no word matched, check for single characters
      if (!matched) {
        String char = text[i];
        spans.add(TextSpan(
          text: char,
          style: highlightWordsAndChars.containsKey(char)
              ? TextStyle(color: highlightWordsAndChars[char], fontWeight: FontWeight.normal)
              : style,
        ));
        i++; // Move to next character
      }
    }

    return TextSpan(children: spans, style: style);
  }
}*/


import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/theme/data.dart';

class HighlightTextController extends TextEditingController {
  final Map<String, Color> highlightWordsAndChars;

  HighlightTextController({required this.highlightWordsAndChars});

  @override
  TextSpan buildTextSpan({required BuildContext context, TextStyle? style, required bool withComposing}) {
    String text = this.text;
    final defaultStyle = style ??  TextStyle(color: AppThemes.color9,fontSize: 12, fontWeight: FontWeight.w400);

    // Define regex patterns
    final numberRegex = RegExp(r'\b\d+(\.\d+)?\b|\b\.\d+\b');
    final quotedTextRegex = RegExp(r'"[^"]*"');
    final singleQuoteRegex = RegExp(r"'[^']*'");
    final wordWithDotRegex = RegExp(r'\b\w+\.\w+\b');

    final matches = <_MatchInfo>[];

    // Helper to add matches safely
    void addMatches(RegExp regex, Color color) {
      for (final match in regex.allMatches(text)) {
        matches.add(_MatchInfo(match.start, match.end, color));
      }
    }

    addMatches(quotedTextRegex, QueryColorConstants.color43E46);
    addMatches(singleQuoteRegex, QueryColorConstants.color43E46);
    addMatches(numberRegex, QueryColorConstants.color29BB81);

    // Handle dot-separated words with custom colors
    for (final match in wordWithDotRegex.allMatches(text)) {
      final dotIndex = text.indexOf('.', match.start);
      if (dotIndex != -1) {
        matches.add(_MatchInfo(match.start, dotIndex,AppThemes.color9));
        matches.add(_MatchInfo(dotIndex, dotIndex + 1, defaultStyle.color ?? AppThemes.color9));
        matches.add(_MatchInfo(dotIndex + 1, match.end, QueryColorConstants.color5297E8));
      }
    }

    // Add keywords (with word boundaries)
    highlightWordsAndChars.forEach((word, color) {
      int index = text.indexOf(word);
      while (index != -1) {
        bool isStartValid = (index == 0 || !RegExp(r'\w').hasMatch(text[index - 1]));
        bool isEndValid = (index + word.length == text.length || !RegExp(r'\w').hasMatch(text[index + word.length]));
        if (isStartValid && isEndValid) {
          matches.add(_MatchInfo(index, index + word.length, color));
        }
        index = text.indexOf(word, index + word.length);
      }
    });

    // Sort matches by start index
    matches.sort((a, b) => a.start.compareTo(b.start));

    // Build spans without overlapping
    final spans = <TextSpan>[];
    int lastIndex = 0;
    for (final match in matches) {
      if (match.start >= lastIndex) {
        // Add normal text before match
        if (match.start > lastIndex) {
          spans.add(TextSpan(text: text.substring(lastIndex, match.start), style: defaultStyle));
        }
        // Add highlighted match
        spans.add(TextSpan(
          text: text.substring(match.start, match.end),
          style: defaultStyle.copyWith(color: match.color),
        ));
        lastIndex = match.end;
      }
    }

    // Add remaining normal text
    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex), style: defaultStyle));
    }

    return TextSpan(children: spans, style: defaultStyle);
  }
}

class _MatchInfo {
  final int start;
  final int end;
  final Color color;
  _MatchInfo(this.start, this.end, this.color);
}

