import 'package:flutter/material.dart';
import '../models/folder.dart';
import '../models/card.dart';
import '../repositories/card_repository.dart';
import 'add_edit_card_screen.dart';

class CardsScreen extends StatefulWidget {
  final Folder folder;
  CardsScreen({required this.folder});

  @override
  _CardsScreenState createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  final cardRepo = CardRepository();
  List<CardModel> cards = [];

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  void _loadCards() async {
    cards = await cardRepo.getCardsByFolder(widget.folder.id!);
    setState(() {});
  }

  void _deleteCard(int id) async {
    await cardRepo.deleteCard(id);
    _loadCards();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.folder.folderName} Cards')),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, childAspectRatio: 0.7),
        itemCount: cards.length,
        itemBuilder: (context, index) {
          final card = cards[index];
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(
                    card.imageUrl ?? 'assets/cards/placeholder.png',
                    fit: BoxFit.cover,
                  ),
                ),
                Text(card.cardName),
                IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => _deleteCard(card.id!)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => AddEditCardScreen(folder: widget.folder)),
          );
          _loadCards();
        },
      ),
    );
  }
}
