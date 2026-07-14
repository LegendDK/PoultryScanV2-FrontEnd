import 'package:flutter/material.dart';

class ScannerOverlay extends StatelessWidget {

  final Animation<double> animation;

  const ScannerOverlay({
    super.key,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .width * .85;

    final height = width * .72;

    return Stack(
        alignment: Alignment.center,
        children: [

          Container(
            color: Colors.black.withOpacity(.35),
          ),

          SizedBox(
            width: width,
            height: height,

            child: Stack(
              children: [

                const _Corner(
                  top: 0,
                  left: 0,
                  rotate: 0,
                ),

                const _Corner(
                  top: 0,
                  right: 0,
                  rotate: 90,
                ),

                const _Corner(
                  bottom: 0,
                  left: 0,
                  rotate: 270,
                ),

                const _Corner(
                  bottom: 0,
                  right: 0,
                  rotate: 180,
                ),

                AnimatedBuilder(
                  animation: animation,
                  builder: (_, __) {
                    return Positioned(
                      left: 0,
                      right: 0,
                      top: animation.value * (height - 2),
                      child: const _ScannerLine(),
                    );
                  },
                ),

                const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.camera_alt_outlined,
                        color: Colors.white38,
                        size: 46,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Arahkan kamera ke kotoran ayam",
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ]
    );
  }

}

class _Corner extends StatelessWidget {

  final double? top;
  final double? left;
  final double? right;
  final double? bottom;
  final int rotate;

  const _Corner({

    this.top,

    this.left,

    this.right,

    this.bottom,

    required this.rotate,

  });

  @override
  Widget build(BuildContext context) {
    return Positioned(

      top: top,

      left: left,

      right: right,

      bottom: bottom,

      child: RotatedBox(

        quarterTurns: rotate ~/ 90,

        child: SizedBox(

          width: 34,

          height: 34,

          child: CustomPaint(

            painter: _CornerPainter(),

          ),

        ),

      ),

    );
  }

}

class _CornerPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()

      ..color = const Color(0xff00E676)

      ..strokeWidth = 4

      ..style = PaintingStyle.stroke

      ..strokeCap = StrokeCap.round;

    canvas.drawLine(

      const Offset(0, 0),

      Offset(size.width, 0),

      paint,

    );

    canvas.drawLine(

      const Offset(0, 0),

      Offset(0, size.height),

      paint,

    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;

}

class _ScannerLine extends StatelessWidget {

  const _ScannerLine();

  @override
  Widget build(BuildContext context) {
    return Container(

      height: 3,

      decoration: BoxDecoration(

        gradient: LinearGradient(

          colors: [

            Colors.transparent,

            const Color(0xff00E676),

            Colors.white,

            const Color(0xff00E676),

            Colors.transparent,

          ],

        ),

        boxShadow: [

          BoxShadow(

            color: const Color(0xff00E676).withOpacity(.8),

            blurRadius: 18,

            spreadRadius: 2,

          ),

        ],

      ),

    );
  }

}