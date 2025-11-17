import 'package:flutter/material.dart';
import 'package:screen_designs/spotify_player/spotify_utilities.dart';

class SpotfiyPlayer extends StatelessWidget {
  const SpotfiyPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text('ŞARKI ÇALINIYOR', style: TextStyle(fontSize: 12)),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_vert))],
        leading: IconButton(
          icon: Icon(Icons.expand_more, size: 35),
          onPressed: () {},
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: PaddingUtilities().basicPageHorizontalPadding,
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 40),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 25),
                  child: _CoverImage(),
                ),
                SizedBox(height: 40),
                _SongDescriptionRow(
                  title: 'Exit Music (For A Film)',
                  artist: 'Radiohead',
                ),
                SizedBox(height: 30),
                _SeekBarWidget(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: _ControlButtonsRow(),
                ),
                SizedBox(height: 20),
                _OtherButtonsRow(),
                SizedBox(height: 20),
                _LyricsBoxWidget(),
                SizedBox(height: 20),
                _AboutArtistCard(),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AboutArtistCard extends StatelessWidget {
  const _AboutArtistCard();

  @override
  Widget build(BuildContext context) {
    final String imageUrl =
        'https://i.guim.co.uk/img/media/23197275bfeb05d00a18ce0dbb47695c6c7f8943/313_72_3483_2091/master/3483.jpg?width=1200&height=900&quality=85&auto=format&fit=crop&s=b5de804c70e1182b0b95f964b055d96f';
    final String artistDescription =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. In porttitor orci eu nisl cursus hendrerit. Nunc tincidunt vehicula massa vel ornare. Aenean ut arcu nec nibh iaculis malesuada sit amet ac urna. Fusce arcu nisl, rutrum eu mattis ullamcorper, cursus tincidunt metus. Vestibulum ut vestibulum magna. Donec eu molestie nisi. Nam sit amet leo id ligula aliquam venenatis non quis turpis. Vestibulum lacinia nulla purus. Nunc malesuada massa a condimentum ultricies. Nulla facilisi. Pellentesque viverra, quam eget sodales mattis, lectus nisl accumsan tellus, at aliquet nunc nulla et metus. Duis congue euismod quam ac congue.';
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Card(
        elevation: 2,
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  child: Image.network(imageUrl),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Sanatçı hakkında',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dünyada #82',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      Row(
                        spacing: 4,
                        children: [
                          Text(
                            'Radiohead',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.verified, size: 18),
                        ],
                      ),
                      Text(
                        'Aylık 43.2 Mn dinleyici',
                        style: TextStyleUtilities().artistDescriptionTextStyle,
                      ),
                    ],
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: Text(
                      'Takip Et',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: ExpandableText(
                text: artistDescription,
                style: TextStyleUtilities().artistDescriptionTextStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LyricsBoxWidget extends StatelessWidget {
  const _LyricsBoxWidget();

  @override
  Widget build(BuildContext context) {
    final String songLyrics = '''Wake from your sleep
The drying of your tears
Today, we escape, we escape
Pack and get dressed
Before your father hears us
Before all hell breaks loose
Breathe, keep breathing
Don't lose your nerve
Breathe, keep breathing
I can't do this alone
Sing us a song
A song to keep us warm
There's such a chill, such a chill
And you can laugh
A spineless laugh
We hope your rules and wisdom choke you
Now we are one in everlasting peace
We hope that you choke, that you choke
We hope that you choke, that you choke
We hope that you choke, that you choke''';
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        // ignore: deprecated_member_use
        color: ColorUtilities().spotifyGreen.withOpacity(0.9),
      ),
      height: 300,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Şarkı sözleri',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.share),
                            padding: EdgeInsets.zero,
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.fullscreen),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(songLyrics, style: TextStyleUtilities().lyricsTextStyle),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 60,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OtherButtonsRow extends StatelessWidget {
  const _OtherButtonsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          radius: 10,
          borderRadius: BorderRadius.circular(10),
          splashColor: Colors.transparent,
          child: Row(
            children: [
              Icon(Icons.phone_iphone),
              Padding(
                padding: const EdgeInsets.all(3.0),
                child: Text(
                  'Bu Telefon',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
          onTap: () {},
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.share, color: Colors.white),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.queue_music_outlined, color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }
}

class _ControlButtonsRow extends StatelessWidget {
  const _ControlButtonsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.shuffle, color: Colors.white),
          iconSize: IconSizesUtilities().smallIcon,
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        IconButton(
          icon: Icon(Icons.skip_previous, color: Colors.white),
          iconSize: IconSizesUtilities().midIcon,
          onPressed: () {},
          padding: EdgeInsets.symmetric(horizontal: 10),
          constraints: const BoxConstraints(),
        ),
        IconButton(
          icon: Icon(Icons.play_circle, color: Colors.white),
          iconSize: IconSizesUtilities().bigIcon,
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        IconButton(
          icon: Icon(Icons.skip_next, color: Colors.white),
          iconSize: IconSizesUtilities().midIcon,
          onPressed: () {},
          padding: EdgeInsets.symmetric(horizontal: 10),
          constraints: const BoxConstraints(),
        ),
        IconButton(
          icon: Icon(Icons.repeat, color: Colors.white),
          iconSize: IconSizesUtilities().smallIcon,
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }
}

class _SongDescriptionRow extends StatelessWidget {
  const _SongDescriptionRow({required this.title, required this.artist});
  final String title;
  final String artist;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyleUtilities().titleTextStyle),
            Text(artist, style: TextStyleUtilities().artistTextStyle),
          ],
        ),
        Row(
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(Icons.close, size: IconSizesUtilities().smallIcon),
              onPressed: () {},
            ),
            IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(
                Icons.add_circle_outline,
                size: IconSizesUtilities().smallIcon,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}

class _CoverImage extends StatelessWidget {
  const _CoverImage();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        'https://upload.wikimedia.org/wikipedia/en/b/ba/Radioheadokcomputer.png',
        height: 350,
        fit: BoxFit.fill,
      ),
    );
  }
}

class _SeekBarWidget extends StatelessWidget {
  const _SeekBarWidget();
  final double songDuration = 4.27;
  final double songValue = 1.45;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 3,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
            overlayShape: SliderComponentShape.noOverlay,
            activeTrackColor: ColorUtilities().spotifyGreen,
            inactiveTrackColor: Colors.grey.shade800,
            thumbColor: ColorUtilities().spotifyGreen,
          ),
          child: Slider(
            max: songDuration,
            value: songValue,
            onChanged: (value) {},
            padding: EdgeInsets.zero,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$songValue',
              style: TextStyleUtilities().seekBarDurationTextStyle,
            ),
            Text(
              '$songDuration',
              style: TextStyleUtilities().seekBarDurationTextStyle,
            ),
          ],
        ),
      ],
    );
  }
}

class ExpandableText extends StatefulWidget {
  final String text;
  final int maxLines;
  final TextStyle? style;
  final Duration duration;

  const ExpandableText({
    super.key,
    required this.text,
    this.maxLines = 3,
    this.style,
    this.duration = const Duration(milliseconds: 300),
  });

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final textStyle =
        widget.style ??
        const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Metin taşma kontrolü
        final span = TextSpan(text: widget.text, style: textStyle);
        final tp = TextPainter(
          text: span,
          maxLines: widget.maxLines,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        final isOverflowing = tp.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👇 AnimatedSize ile metin geçişini yumuşatıyoruz
            AnimatedSize(
              duration: widget.duration,
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: _expanded
                    ? const BoxConstraints()
                    : BoxConstraints(
                        maxHeight: tp.preferredLineHeight * widget.maxLines + 6,
                      ),
                child: Text(
                  widget.text,
                  style: textStyle,
                  softWrap: true,
                  overflow: TextOverflow.fade,
                ),
              ),
            ),
            if (isOverflowing)
              TextButton(
                onPressed: () => setState(() => _expanded = !_expanded),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(50, 24),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  _expanded ? 'Daha az göster' : 'Devamını oku',
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 13,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
