import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/utilities/instagram_utilities.dart';

class StoryAvatar extends StatelessWidget {
  final double size;
  final double ringWidth;
  final double borderWidht;
  final String? imageUrl;
  final String? username;
  final bool isSeen;
  const StoryAvatar({
    super.key,
    this.size = 80,
    this.ringWidth = 3,
    this.borderWidht = 3,
    this.imageUrl,
    required this.username,
    this.isSeen = false,
  });

  @override
  Widget build(BuildContext context) {
    final double innerDiameter = size - ringWidth * 2 - borderWidht * 2;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6.0),
          child: GestureDetector(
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
          ),
        ),
        username == null || username!.isEmpty
            ? SizedBox(height: 0)
            : SizedBox(height: 6),
        SizedBox(
          width: size + 8,
          child: username == null || username!.isEmpty
              ? null
              : Text(
                  username!,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                ),
        ),
      ],
    );
  }
}
