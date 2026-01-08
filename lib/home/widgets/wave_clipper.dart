import 'package:flutter/material.dart';

class WaveClipper extends CustomClipper<Path> {
  final double heightFactor;

  WaveClipper(this.heightFactor);

  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0, size.height * heightFactor);

    path.quadraticBezierTo(
      size.width / 2,
      size.height * (heightFactor + 0.08),
      size.width,
      size.height * heightFactor,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(WaveClipper oldClipper) => true;
}
