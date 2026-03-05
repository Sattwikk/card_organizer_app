import 'package:flutter/material.dart';
import '../models/folder.dart';
import '../models/card.dart';
import '../repositories/card_repository.dart';

class AddEditCardScreen extends StatefulWidget {
  final Folder folder;
  final CardModel? card;

  AddEditCardScreen({required this.folder, this.card});

  @override
  _AddEditCardScreenState createState() => _AddEditCardScreenState();
}

class _AddEditCardScreenState extends State<AddEditCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _cardRepo = CardRepository();
  String? _selectedSuit;

  @override
  void initState() {
    super.initState();
    if (widget.card != null) {
      _nameController.text = widget.card!.cardName;
      _selectedSuit = widget.card!.suit;
    } else {
      _selectedSuit = widget.folder.folderName;
    }
  }

  void _saveCard() async {
    if (_formKey.currentState!.validate()) {
      final card = CardModel(
        id: widget.card?.id,
        cardName: _nameController.text,
        suit: _selectedSuit!,
        imageUrl:
            'assets/cards/${_selectedSuit!.toLowerCase()}_${_nameController.text}.png',
        folderId: widget.folder.id!,
      );
      if (widget.card == null) {
        await _cardRepo.insertCard(card);
      } else {
        await _cardRepo.updateCard(card);
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: Text(widget.card == null ? 'Add Card' : 'Edit Card')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                    labelText: 'Card Name (1-13, Ace, King, Queen, Jack)'),
                validator: (val) => val!.isEmpty ? 'Enter card name' : null,
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _selectedSuit,
                items: ['Hearts', 'Spades', 'Diamonds', 'Clubs'].map((suit) {
                  return DropdownMenuItem(value: suit, child: Text(suit));
                }).toList(),
                onChanged: (val) => setState(() => _selectedSuit = val),
                decoration: InputDecoration(labelText: 'Suit'),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _saveCard, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
