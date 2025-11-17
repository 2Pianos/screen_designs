import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/utilities/instagram_utilities.dart';

class ProfileAvatar extends StatelessWidget {
  final double size;
  final double ringWidth;
  final double borderWidht;
  final String? imageUrl;
  final bool isSeen;
  const ProfileAvatar({
    super.key,
    this.size = 40,
    this.ringWidth = 2,
    this.borderWidht = 2,
    this.imageUrl,
    this.isSeen = false,
  });

  @override
  Widget build(BuildContext context) {
    final double innerDiameter = size - ringWidth * 2 - borderWidht * 2;
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(ringWidth),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSeen ? Colors.grey.shade300 : null,
          gradient: isSeen
              ? null
              : LinearGradient(
                  colors: [
                    ColorUtilities().primaryStoryColor,
                    ColorUtilities().secondaryStoryColor,
                  ],
                ),
        ),
        child: Container(
          width: innerDiameter,
          height: innerDiameter,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(
              width: borderWidht,
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
          ),
          child: ClipOval(
            child: imageUrl == null || imageUrl!.isEmpty
                ? Icon(
                    Icons.person,
                    size: innerDiameter * 0.6,
                    color: Colors.grey.shade600,
                  )
                : Image.network(
                    imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.person,
                      size: innerDiameter * 0.6,
                      color: Colors.grey.shade600,
                    ),
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Center(
                        child: SizedBox(
                          width: innerDiameter * 0.3,
                          height: innerDiameter * 0.3,
                          child: CircularProgressIndicator(
                            color: ColorUtilities().primaryStoryColor,
                            strokeWidth: 2,
                            value: (progress.expectedTotalBytes != null)
                                ? progress.cumulativeBytesLoaded /
                                      progress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
