
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SpinningBottle extends StatefulWidget {
  final int playerCount;
  final Function(int) onSpinComplete;

  const SpinningBottle({
    super.key,
    required this.playerCount,
    required this.onSpinComplete,
  });

  @override
  SpinningBottleState createState() => SpinningBottleState();
}

class SpinningBottleState extends State<SpinningBottle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _currentTurns = 0.0;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );
    _animation = AlwaysStoppedAnimation(_currentTurns);
  }

  void spin() {
    if (_controller.isAnimating) return;
    _controller.reset();

    final selectedPlayerIndex = _random.nextInt(widget.playerCount);
    final anglePerPlayer = 1.0 / widget.playerCount;
    final targetTurns = anglePerPlayer * selectedPlayerIndex;

    final beginTurns = _currentTurns;
    final extraRotations = _random.nextInt(5) + 5;

    final currentFullRotations = beginTurns.floor();
    final endTurns = currentFullRotations + extraRotations + targetTurns;

    setState(() {
      _animation = Tween<double>(
        begin: beginTurns,
        end: endTurns,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ));
    });

    _controller.forward().whenComplete(() {
      _currentTurns = endTurns;
      widget.onSpinComplete(selectedPlayerIndex);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: spin,
      child: RotationTransition(
        turns: _animation,
        child: SvgPicture.asset(
          'assets/images/bottle.svg',
          width: 150,
          height: 150,
        ),
      ),
    );
  }
}
