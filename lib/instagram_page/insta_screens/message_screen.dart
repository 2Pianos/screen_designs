import 'dart:math';
import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/widgets/story_avatar.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final random = Random();

    final states = [
      MessageState.newMessage,
      MessageState.seenRecently,
      MessageState.delivered,
      MessageState.emoteDropped,
    ];

    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _messageSearchBarBuild(),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, index) => StoryAvatar(
                    imageUrl: 'https://picsum.photos/id/237/200/300',
                    username: 'username$index',
                    ringWidth: 0,
                    borderWidht: 0,
                    size: 70,
                  ),
                ),
              ),
            ),
            ListView.builder(
              itemCount: 10,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final state = states[random.nextInt(states.length)];
                return _MessageListTile('username$index', state);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _messageSearchBarBuild() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 40, maxHeight: 40),
        child: SearchBar(
          hintText: 'Ara',
          hintStyle: const WidgetStatePropertyAll(
            TextStyle(color: Colors.white54, fontSize: 14),
          ),
          leading: const Icon(Icons.search, color: Colors.white54, size: 20),
          backgroundColor: const WidgetStatePropertyAll(Colors.white10),
          elevation: const WidgetStatePropertyAll(0),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(color: Colors.white, fontSize: 15),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          ),
        ),
      ),
    );
  }
}

enum MessageState { newMessage, seenRecently, delivered, emoteDropped }

class _MessageListTile extends StatelessWidget {
  const _MessageListTile(this.username, this.state);

  final String username;
  final MessageState state;

  String getSubtitle() {
    switch (state) {
      case MessageState.newMessage:
        return '${Random().nextInt(8) + 1} yeni mesaj';
      case MessageState.seenRecently:
        return '${Random().nextInt(58) + 1} dakika önce görüldü';
      case MessageState.delivered:
        return '${Random().nextInt(58) + 1} dakika önce gönderildi';
      case MessageState.emoteDropped:
        return 'mesajına ❤️ ifadesini bıraktı';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isNew = state == MessageState.newMessage;

    return ListTile(
      horizontalTitleGap: 2,
      contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      leading: StoryAvatar(
        imageUrl: 'https://picsum.photos/200',
        username: '',
        ringWidth: 0,
        borderWidht: 0,
        size: 54,
      ),
      title: Text(
        username,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      subtitle: Text(
        getSubtitle(),
        style: TextStyle(
          fontWeight: isNew ? FontWeight.bold : FontWeight.normal,
          fontSize: 13,
          color: isNew ? Colors.white : Colors.white70,
        ),
      ),
      trailing: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.camera_alt_outlined),
      ),
    );
  }
}
