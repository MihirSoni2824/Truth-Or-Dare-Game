
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:myapp/models/player_model.dart';
import 'package:myapp/providers/game_provider.dart';
import 'package:myapp/providers/theme_provider.dart';
import 'package:myapp/widgets/spinning_bottle.dart';
import 'package:provider/provider.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GlobalKey<SpinningBottleState> _bottleKey = GlobalKey<SpinningBottleState>();
  bool _isSpinning = false;

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Truth or Dare'),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme();
            },
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDarkMode
                ? [Colors.grey[850]!, Colors.grey[900]!]
                : [Colors.deepPurple, Colors.purple.shade300],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Consumer<GameProvider>(
            builder: (context, provider, child) {
              if (provider.selectedPlayer == null) {
                return _buildSpinningUI(provider);
              }
              return _buildQuestionUI(provider);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSpinningUI(GameProvider gameProvider) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Spin the Bottle!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: 300,
          height: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ..._buildPlayerAvatars(gameProvider.players),
              SpinningBottle(
                key: _bottleKey,
                playerCount: gameProvider.players.length,
                onSpinComplete: (selectedIndex) {
                  Future.delayed(const Duration(seconds: 2), () {
                    gameProvider.selectPlayer(index: selectedIndex);
                    setState(() {
                      _isSpinning = false;
                    });
                  });
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.deepPurple,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          onPressed: () {
            if (!_isSpinning) {
              setState(() {
                _isSpinning = true;
              });
              _bottleKey.currentState?.spin();
            }
          },
          child: _isSpinning ? const CircularProgressIndicator() : const Text('SPIN'),
        ),
      ],
    );
  }

  List<Widget> _buildPlayerAvatars(List<Player> players) {
    final double angle = (2 * pi) / players.length;
    return List.generate(players.length, (index) {
      final double x = 140 * cos(angle * index - pi / 2);
      final double y = 140 * sin(angle * index - pi / 2);
      return Transform.translate(
        offset: Offset(x, y),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                players[index].name[0].toUpperCase(),
                style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              players[index].name,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildQuestionUI(GameProvider gameProvider) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${gameProvider.selectedPlayer!.name}, it\'s your turn!',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 30),
          if (gameProvider.question == null)
            _buildTruthDareButtons(gameProvider)
          else
            _buildQuestionDisplay(gameProvider),
        ],
      ),
    );
  }

  Widget _buildTruthDareButtons(GameProvider gameProvider) {
    return Column(
      children: [
        const Text(
          'Choose wisely...',
          style: TextStyle(fontSize: 20, color: Colors.white70),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildChoiceButton(gameProvider, 'Truth', true),
            const SizedBox(width: 20),
            _buildChoiceButton(gameProvider, 'Dare', false),
          ],
        ),
      ],
    );
  }

  Widget _buildChoiceButton(GameProvider gameProvider, String text, bool isTruth) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isTruth ? Colors.lightGreenAccent : Colors.orangeAccent,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
        textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      onPressed: () {
        gameProvider.getQuestion(isTruth);
      },
      child: Text(text),
    );
  }

  Widget _buildQuestionDisplay(GameProvider gameProvider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Text(
            gameProvider.isTruth ? 'TRUTH' : 'DARE',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: gameProvider.isTruth ? Colors.lightGreenAccent : Colors.orangeAccent,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            gameProvider.question!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, color: Colors.white),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.deepPurple,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
            onPressed: () {
              gameProvider.resetTurn();
            },
            child: const Text('Next Turn', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
