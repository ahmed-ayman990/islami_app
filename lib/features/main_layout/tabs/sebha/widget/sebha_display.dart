import 'dart:math' as math;
import 'package:flutter/material.dart';

class SebhaDisplay extends StatelessWidget {
  final VoidCallback onTap;
  final int index;
  final int counter;
  final int total;
  final List<String> zekrList;
  final Size size;
  final double headHeight;
  final double beadHeight;
  final double circleRadius;

  const SebhaDisplay({
    required this.circleRadius,
    required this.size,
    required this.index,
    required this.counter,
    required this.total,
    required this.onTap,
    required this.beadHeight,
    required this.headHeight,
    required this.zekrList,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double containerWidth = circleRadius * 2 + beadHeight;
    double containerHeight = circleRadius * 2 + beadHeight;

    return SizedBox(
      height: size.height * 0.55,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 0,
            height: headHeight,
            child: Image.asset("assets/images/SebhaBody.png"),
          ),
          Positioned(
            top: headHeight * 0.65,
            child: GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: containerWidth,
                height: containerHeight,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(circleRadius * 2, circleRadius * 2),
                      painter: TheardPainter(const Color(0xffE2BE7F)),
                    ),
                    // Rotating Beads
                    AnimatedRotation(
                      turns: total / 33.0,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      child: SizedBox(
                        width: containerWidth,
                        height: containerHeight,
                        child: Stack(
                          children: buildBeads(),
                        ),
                      ),
                    ),
                    if (zekrList.isNotEmpty && index < zekrList.length)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            zekrList[index],
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "$counter",
                            style: const TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> buildBeads() {
    return List.generate(
      33,
      (beadIndex) {
        final double angel = (2 * math.pi * beadIndex / 33) - (math.pi / 2);
        final double x = circleRadius * math.cos(angel);
        final double y = circleRadius * math.sin(angel);
        return Positioned(
          left: circleRadius + x,
          top: circleRadius + y,
          child: Transform.rotate(
            angle: angel + (math.pi / 2),
            child: Image.asset(
              "assets/images/SebhaBody.png",
              width: beadHeight,
              height: beadHeight,
            ),
          ),
        );
      },
    );
  }
}

class TheardPainter extends CustomPainter {
  final Color color;

  TheardPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
