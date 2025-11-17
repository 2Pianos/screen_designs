import 'package:flutter/material.dart';

class PaddingUtilities {
  final EdgeInsets basicPageHorizontalPadding = EdgeInsets.symmetric(
    horizontal: 30,
  );
}

class IconSizesUtilities {
  final double bigIcon = 70;
  final double midIcon = 50;
  final double smallIcon = 35;
}

class ColorUtilities {
  final Color spotifyGreen = Colors.greenAccent.shade400;
}

class TextStyleUtilities {
  final TextStyle titleTextStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  final TextStyle artistTextStyle = TextStyle(
    fontSize: 12,
    color: Colors.white70,
  );
  final TextStyle seekBarDurationTextStyle = TextStyle(
    color: Colors.white70,
    fontSize: 12,
  );
  final TextStyle lyricsTextStyle = TextStyle(
    fontSize: 22,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.bold,
  );
  final TextStyle artistDescriptionTextStyle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: Colors.white54,
  );
}
