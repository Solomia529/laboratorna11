import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';

class ColorSliderRow extends StatelessWidget {
  final String channel; // 'Red' | 'Green' | 'Blue'
  const ColorSliderRow({super.key, required this.channel});

  @override
  Widget build(BuildContext context) {
    return Consumer<ColorProvider>(
      builder: (context, provider, _) {
        int val;
        if (channel == 'Red') val = provider.red;
        else if (channel == 'Green') val = provider.green;
        else val = provider.blue;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style.copyWith(fontSize: 16),
                  children: [
                    TextSpan(text: '$channel: '),
                    TextSpan(text: '$val', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: Colors.purple[700],
                  inactiveTrackColor: Colors.grey[300],
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
                ),
                child: Slider(
                  value: val.toDouble(),
                  min: 0,
                  max: 250,
                  divisions: 250,
                  onChanged: (double value) {
                    final int v = value.round();
                    final provider = context.read<ColorProvider>();
                    if (channel == 'Red') provider.setRed(v);
                    else if (channel == 'Green') provider.setGreen(v);
                    else provider.setBlue(v);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
