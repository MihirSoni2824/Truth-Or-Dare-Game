
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/providers/game_provider.dart';
import 'package:myapp/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class AddPlayersScreen extends StatefulWidget {
  const AddPlayersScreen({super.key});

  @override
  State<AddPlayersScreen> createState() => _AddPlayersScreenState();
}

class _AddPlayersScreenState extends State<AddPlayersScreen> {
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Players'),
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme();
            },
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Player Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_nameController.text.isNotEmpty) {
                  gameProvider.addPlayer(_nameController.text);
                  _nameController.clear();
                }
              },
              child: const Text('Add Player'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Consumer<GameProvider>(
                builder: (context, provider, child) {
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 2.5,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: provider.players.length,
                    itemBuilder: (context, index) {
                      final player = provider.players[index];
                      return Chip(
                        avatar: CircleAvatar(
                          child: Text(player.name[0].toUpperCase()),
                        ),
                        label: Text(player.name),
                        onDeleted: () {
                          provider.removePlayer(player);
                        },
                      );
                    },
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: gameProvider.players.length >= 2
                  ? () {
                      context.go('/game');
                    }
                  : null,
              child: const Text('Start Game'),
            ),
          ],
        ),
      ),
    );
  }
}
