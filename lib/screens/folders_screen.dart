import 'package:flutter/material.dart';
import '../repositories/folder_repository.dart';
import '../models/folder.dart';
import 'cards_screen.dart';

class FoldersScreen extends StatefulWidget {
  @override
  _FoldersScreenState createState() => _FoldersScreenState();
}

class _FoldersScreenState extends State<FoldersScreen> {
  final folderRepo = FolderRepository();
  List<Folder> folders = [];

  @override
  void initState() {
    super.initState();
    _loadFolders();
  }

  void _loadFolders() async {
    folders = await folderRepo.getFolders();
    if (folders.isEmpty) {
      // Prepopulate default suits
      final defaultSuits = ['Hearts', 'Spades', 'Diamonds', 'Clubs'];
      for (var suit in defaultSuits) {
        await folderRepo.insertFolder(
            Folder(folderName: suit, timestamp: DateTime.now().toString()));
      }
      folders = await folderRepo.getFolders();
    }
    setState(() {});
  }

  void _deleteFolder(int id) async {
    await folderRepo.deleteFolder(id);
    _loadFolders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Folders')),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 2),
        itemCount: folders.length,
        itemBuilder: (context, index) {
          final folder = folders[index];
          return Card(
            child: ListTile(
              title: Text(folder.folderName),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CardsScreen(folder: folder)),
              ),
              trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: () => _deleteFolder(folder.id!),
              ),
            ),
          );
        },
      ),
    );
  }
}
