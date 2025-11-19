import 'package:flutter/material.dart';
import 'package:workshop_4sim2_2526/entities/game.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  final List<Game> _games = [];
  final String _description =
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla est nisl, "
      "sollicitudin ac sodales eget, lacinia ut libero. Sed libero nisl, sodales "
      "et quam ultrices, lacinia laoreet erat. Maecenas iaculis consequat enim "
      "id dignissim. Aliquam hendrerit porttitor quam, non accumsan mi varius vel. "
      "Aenean fringilla et felis quis sodales. Nam et nisi blandit, accumsan "
      "lectus vulputate, tristique neque.";

  @override
  void initState() {
    super.initState();
    _games.add(Game(
        "Devil May Cry 5", _description, "assets/images/dmc5.jpg", 200, 2000));
    _games.add(
        Game("RE VIII", _description, "assets/images/re8.jpg", 200, 4000));
    _games.add(
        Game("RDR 2", _description, "assets/images/rdr2.jpg", 150, 5000));
    _games.add(
        Game("NFS Heat", _description, "assets/images/nfs.jpg", 100, 6000));
    _games.add(
        Game("FIFA 22", _description, "assets/images/fifa.jpg", 100, 3000));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Ma bibliothèque"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: _games.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,              // 2 colonnes
            crossAxisSpacing: 8.0,          // espacement horizontal
            mainAxisSpacing: 8.0,           // espacement vertical
            childAspectRatio: 3 / 2,        // ratio largeur/hauteur de la carte
          ),
          itemBuilder: (BuildContext context, int index) {
            final game = _games[index];
            return _GameCard(game: game);
          },
        ),
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  final Game game;

  const _GameCard({required this.game});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {

        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.asset(
                game.image,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4),
              child: Text(
                game.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}