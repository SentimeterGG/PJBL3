import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';

extension ClampTextTheme on TextTheme {
  Widget titleMediumText(
    String text, {
    int maxLines = 1,
    double? minFontSize,
    double? maxFontSize,
    TextStyle? style,        // keep your style merge
    TextAlign textAlign = TextAlign.start, // add textAlign
  }) {
    return AutoSizeText(
      text,
      style: titleMedium?.merge(style),
      maxLines: maxLines,
      minFontSize: minFontSize ?? 18,
      maxFontSize: maxFontSize ?? titleMedium?.fontSize ?? 42,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    );
  }

  Widget titleSmallText(
    String text, {
    int maxLines = 1,
    double? minFontSize,
    double? maxFontSize,
    TextStyle? style,
    TextAlign textAlign = TextAlign.start,
  }) {
    return AutoSizeText(
      text,
      style: titleSmall?.merge(style),
      maxLines: maxLines,
      minFontSize: minFontSize ?? 16,
      maxFontSize: maxFontSize ?? titleSmall?.fontSize ?? 36,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    );
  }

  Widget bodyLargeText(
    String text, {
    int maxLines = 1,
    double? minFontSize,
    double? maxFontSize,
    TextStyle? style,
    TextAlign textAlign = TextAlign.start,
  }) {
    return AutoSizeText(
      text,
      style: bodyLarge?.merge(style),
      maxLines: maxLines,
      minFontSize: minFontSize ?? 14,
      maxFontSize: maxFontSize ?? bodyLarge?.fontSize ?? 28,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    );
  }

  Widget bodyMediumText(
    String text, {
    int maxLines = 1,
    double? minFontSize,
    double? maxFontSize,
    TextStyle? style,
    TextAlign textAlign = TextAlign.start,
  }) {
    return AutoSizeText(
      text,
      style: bodyMedium?.merge(style),
      maxLines: maxLines,
      minFontSize: minFontSize ?? 12,
      maxFontSize: maxFontSize ?? bodyMedium?.fontSize ?? 18,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    );
  }

  Widget bodySmallText(
    String text, {
    int maxLines = 1,
    double? minFontSize,
    double? maxFontSize,
    TextStyle? style,
    TextAlign textAlign = TextAlign.start,
  }) {
    return AutoSizeText(
      text,
      style: bodySmall?.merge(style),
      maxLines: maxLines,
      minFontSize: minFontSize ?? 10,
      maxFontSize: maxFontSize ?? bodySmall?.fontSize ?? 16,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    );
  }
}
