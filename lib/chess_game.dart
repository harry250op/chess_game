import 'dart:ui';

import 'package:chess_game/figure/pawn.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

class ChessGame extends FlameGame {
  @override
  Color backgroundColor() {
    return Colors.grey;
  }

  @override
  void render(Canvas canvas) {
    final height = 600;
    final squareSize = height / 8;
    bool isBlack = true;
    for (int i = 0; i < 8; i++) {
      for (int j = 0; j < 8; j++) {
        canvas.drawRect(
          Rect.fromLTWH(squareSize * j, squareSize * i, squareSize, squareSize),
          Paint()..color = isBlack ? Color(0xFF303030) : Color(0xFFDEDEDE),
        );
        isBlack = !isBlack;
      }
      isBlack = !isBlack;
    }
    super.render(canvas);
  }

  @override
  Future<void> onLoad() async {
    await Flame.device.setLandscape();

    for (int i = 0; i < 8; i++) {
      await add(Pawn(i * 75, 75, false));
    }
    for (int i = 0; i < 8; i++) {
      await add(Pawn(i * 75, 450, true));
    }

    await super.onLoad();
  }
}
