import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame_svg/svg.dart';
import 'package:flame_svg/svg_component.dart';

class Pawn extends SvgComponent with DragCallbacks {
  Pawn(double x, double y, this.isWhite)
    : super(position: Vector2(x, y), size: Vector2(75, 75));
  Vector2? targetPosition;
  Vector2? initialPosition;
  final bool isWhite;
  bool isFirstMove = true;

  @override
  Future<void> onLoad() async {
    svg = !isWhite
        ? await Svg.load('svg/pawn-b.svg')
        : await Svg.load('svg/pawn-w.svg');
  }

  @override
  void onDragStart(DragStartEvent event) {
    size = Vector2(100, 100);
    initialPosition = position.clone();
    super.onDragStart(event);
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    super.onDragUpdate(event);

    position += event.localDelta;
  }

  @override
  void onDragEnd(DragEndEvent event) {
    super.onDragEnd(event);
    size = Vector2(75, 75);
    print(position);
    print(initialPosition);
    if (isWhite
        ? position.y < initialPosition!.y - 20 &&
              initialPosition!.y > position.y - 20
        : position.y + 10 > initialPosition!.y &&
              initialPosition!.y < position.y - 40) {
      if (isWhite
          ? isFirstMove && position.y < initialPosition!.y - 120
          : isFirstMove && position.y > initialPosition!.y + 120) {
        position = Vector2(
          initialPosition!.x,
          isWhite ? initialPosition!.y - 150 : initialPosition!.y + 150,
        );
      } else {
        position = Vector2(
          initialPosition!.x,
          isWhite ? initialPosition!.y - 75 : initialPosition!.y + 75,
        );
      }
    } else {
      position = initialPosition!;
    }
    isFirstMove = false;
  }
}
