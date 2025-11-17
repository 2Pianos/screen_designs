import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/utilities/instagram_utilities.dart';

class UserStoryAvatar extends StatelessWidget {
  final double size;
  final double ringWidth;
  final String? imageUrl;
  final bool isSeen;
  const UserStoryAvatar({
    super.key,
    this.size = 80,
    this.ringWidth = 3,
    this.imageUrl,
    this.isSeen = false,
  });

  @override
  Widget build(BuildContext context) {
    final double innerDiameter = size - ringWidth * 2;
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {},
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: innerDiameter,
                  height: innerDiameter,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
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
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        width: 2,
                      ),
                    ),
                    child: const Icon(Icons.add, color: Colors.black, size: 16),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 6),
          SizedBox(
            width: size + 8,
            child: Text(
              'Hikayen',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}
