
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:myapp/data/questions.dart';
import 'package:myapp/models/player_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameProvider with ChangeNotifier {
  final List<Player> _players = [];
  Player? _selectedPlayer;
  String? _question;
  bool _isTruth = true;

  List<Player> get players => _players;
  Player? get selectedPlayer => _selectedPlayer;
  String? get question => _question;
  bool get isTruth => _isTruth;

  GameProvider() {
    _loadPlayers();
  }

  void addPlayer(String name) {
    if (name.isNotEmpty && !_players.any((p) => p.name == name)) {
      _players.add(Player(name: name));
      _savePlayers();
      notifyListeners();
    }
  }

  void removePlayer(Player player) {
    _players.remove(player);
    _savePlayers();
    notifyListeners();
  }

  void selectPlayer({int? index}) {
    if (_players.isNotEmpty) {
      if (index != null && index < _players.length) {
        _selectedPlayer = _players[index];
      } else {
        final random = Random();
        _selectedPlayer = _players[random.nextInt(_players.length)];
      }
      notifyListeners();
    }
  }

  void getQuestion(bool isTruth) {
    _isTruth = isTruth;
    final random = Random();
    if (isTruth) {
      _question = truthQuestions[random.nextInt(truthQuestions.length)];
    } else {
      _question = dareQuestions[random.nextInt(dareQuestions.length)];
    }
    notifyListeners();
  }

  void resetTurn() {
    _selectedPlayer = null;
    _question = null;
    notifyListeners();
  }

  Future<void> _loadPlayers() async {
    final prefs = await SharedPreferences.getInstance();
    final playerNames = prefs.getStringList('players') ?? [];
    _players.clear();
    for (final name in playerNames) {
      _players.add(Player(name: name));
    }
    notifyListeners();
  }

  Future<void> _savePlayers() async {
    final prefs = await SharedPreferences.getInstance();
    final playerNames = _players.map((p) => p.name).toList();
    await prefs.setStringList('players', playerNames);
  }
}
