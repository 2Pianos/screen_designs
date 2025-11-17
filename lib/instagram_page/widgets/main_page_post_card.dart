import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/widgets/profile_avatar.dart';

class MainPagePostCard extends StatefulWidget {
  final String username;
  final String imageUrl;
  final String postDescription;
  final int postingTime;
  final bool verifiedUser;
  const MainPagePostCard({
    super.key,
    required this.username,
    required this.imageUrl,
    required this.postDescription,
    this.verifiedUser = false,
    required this.postingTime,
  });

  @override
  State<MainPagePostCard> createState() => _MainPagePostCardState();
}

class _MainPagePostCardState extends State<MainPagePostCard> {
  double? _aspectRatio;
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    _loadImageAspectRatio();
  }

  void _loadImageAspectRatio() {
    final image = Image.network(widget.imageUrl);
    final stream = image.image.resolve(const ImageConfiguration());

    late ImageStreamListener listener;
    listener = ImageStreamListener((ImageInfo info, bool _) {
      final width = info.image.width.toDouble();
      final height = info.image.height.toDouble();
      setState(() {
        _aspectRatio = width / height;
      });
      stream.removeListener(listener);
    });

    stream.addListener(listener);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        children: [
          upRowBuild(),
          SizedBox(height: 3),
          if (_aspectRatio != null)
            AspectRatio(
              aspectRatio: _aspectRatio!,
              child: Image.network(
                widget.imageUrl,
                fit: BoxFit.fitWidth,
                cacheWidth: MediaQuery.of(context).size.width.toInt(),
              ),
            )
          else
            Container(
              width: double.infinity,
              height: 300,
              color: Colors.grey[300],
              child: const Center(child: CircularProgressIndicator()),
            ),
          downRowBuild(),
          commentSectionBuild(),
        ],
      ),
    );
  }

  Widget upRowBuild() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Row(
            children: [
              ProfileAvatar(),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 4),
                child: Text(
                  widget.username,
                  style: TextStyle(fontWeight: FontWeight.w400),
                ),
              ),
              widget.verifiedUser
                  ? Icon(
                      Icons.verified_outlined,
                      size: 16,
                      color: Colors.blue.shade400,
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          icon: Icon(Icons.more_vert),
        ),
      ],
    );
  }

  Widget downRowBuild() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(onPressed: () {}, icon: Icon(Icons.favorite_border)),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.mode_comment_outlined),
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.repeat)),
            IconButton(onPressed: () {}, icon: Icon(Icons.send_outlined)),
          ],
        ),
        IconButton(onPressed: () {}, icon: Icon(Icons.bookmark_border)),
      ],
    );
  }

  Widget commentSectionBuild() {
    const int maxChars = 20; // mesela ilk 60 karakter göster
    final String fullText = widget.postDescription;
    final bool isLong = fullText.length > maxChars;
    final String visibleText = isExpanded || !isLong
        ? fullText
        : fullText.substring(0, maxChars);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                text: "huri_dgn ",
                style: const TextStyle(fontWeight: FontWeight.bold),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    debugPrint("huri._.dgn profiline gidiliyor...");
                  },
                children: [
                  TextSpan(
                    text: "ve ",
                    style: const TextStyle(fontWeight: FontWeight.w400),
                  ),
                  TextSpan(
                    text: "diğer kişiler ",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        showModalBottomSheet(
                          isScrollControlled: true,
                          useSafeArea: true,
                          context: context,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          builder: (context) {
                            return LikesBottomSheet(widget: widget);
                          },
                        );
                      },
                  ),
                  const TextSpan(
                    text: "beğendi",
                    style: TextStyle(fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 4),
          Align(
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                text: '${widget.username} ',
                style: TextStyle(fontWeight: FontWeight.bold),
                recognizer: TapGestureRecognizer()..onTap = () {},
                children: [
                  TextSpan(
                    text: visibleText,
                    style: TextStyle(fontWeight: FontWeight.w400),
                  ),
                  TextSpan(
                    text: isExpanded ? '  daha az göster' : '... devamını oku',
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      color: Colors.grey.shade500,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        setState(() => isExpanded = !isExpanded);
                      },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 4),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '${widget.postingTime.toString()} saat önce',
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ),
        ],
      ),
    );
  }
}

class LikesBottomSheet extends StatelessWidget {
  const LikesBottomSheet({super.key, required this.widget});

  final MainPagePostCard widget;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.4,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // 🔹 Üst gri çubuk
                Padding(
                  padding: const EdgeInsets.only(
                    left: 60,
                    right: 60,
                    bottom: 10,
                  ),
                  child: Container(
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.white54,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),

                // 🔹 Başlık
                const Text(
                  'Beğenmeler',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 15),

                // 🔹 Açıklama
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Bu gönderinin toplam beğenme sayısını sadece ... görebilir.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 15),

                // 🔹 Arama barı
                SizedBox(
                  height: 40,
                  child: SearchBar(
                    leading: const Icon(Icons.search),
                    hintText: 'Ara',
                  ),
                ),

                const SizedBox(height: 15),

                // 🔹 Liste kısmı
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: 15,
                    itemBuilder: (context, index) => likeListTileBuild(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget likeListTileBuild() {
    return ListTile(
      leading: ProfileAvatar(size: 50, ringWidth: 0, borderWidht: 0),
      title: const Text('Username'),
      subtitle: const Text('Nick'),
      trailing: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0095F6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
          minimumSize: const Size(0, 32),
        ),
        onPressed: () {},
        child: const Text('Takip Et', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
