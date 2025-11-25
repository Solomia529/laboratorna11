import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';

class ColorPreview extends StatelessWidget {
  final double size;
  const ColorPreview({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return Consumer<ColorProvider>(
      builder: (context, provider, _) {
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: provider.color,
            border: Border.all(color: Colors.black26, width: 1),
          ),
        );
      },
    );
  }
}
