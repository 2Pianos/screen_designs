import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/widgets/main_page_post_card.dart';
import 'package:screen_designs/instagram_page/widgets/stories_row.dart';

class InstagramHomePage extends StatelessWidget {
  const InstagramHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final String generalPostDescription = '''
Curabitur tincidunt pharetra placerat. Ut euismod tincidunt diam, ac aliquet risus faucibus sed. Integer dolor neque, aliquam eu lectus id, lobortis porta ante. Nullam mattis diam et nisl euismod dignissim. Fusce vitae tempor velit, sed cursus mi. Aliquam ex enim, finibus et sagittis at, tempus vel metus. Maecenas vel libero magna. Pellentesque felis metus, auctor id neque nec, vestibulum varius nulla. Curabitur finibus at sem eu rutrum. Curabitur euismod auctor erat ac consequat. Nullam a magna eget nibh vulputate varius. Praesent eu dictum lectus, id tincidunt massa. Nulla sagittis mattis mattis.''';
    final String fatihTerimAyeti =
        '''Fatih Terim : "Onlar Galatasaray forması giyen herkese sevgi gösterektir."''';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            StoriesRow(),
            MainPagePostCard(
              username: 'enes._.dgn',
              imageUrl:
                  'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/AUT_vs._TUR_2016-03-29_%28178%29.jpg/250px-AUT_vs._TUR_2016-03-29_%28178%29.jpg',
              postDescription: fatihTerimAyeti,
              postingTime: 1,
            ),
            MainPagePostCard(
              username: 'serhatplt1033',
              imageUrl:
                  'https://images.pexels.com/photos/1432039/pexels-photo-1432039.jpeg?cs=srgb&dl=pexels-gonchifacello-1432039.jpg&fm=jpg',
              postDescription: generalPostDescription,
              postingTime: 2,
            ),
          ],
        ),
      ),
    );
  }
}
