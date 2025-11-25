import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';
import '../widgets/color_preview.dart';
import '../widgets/color_slider_row.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.purple[200],
      ),
      body: const SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: RGBSection(),
        ),
      ),
    );
  }
}

class RGBSection extends StatelessWidget {
  const RGBSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 70),

        const Center(child: ColorPreview(size: 150)),
        const SizedBox(height: 48),

        const ColorSliderRow(channel: 'Red'),
        const ColorSliderRow(channel: 'Green'),
        const ColorSliderRow(channel: 'Blue'),

        const SizedBox(height: 24),

      ],
    );
  }
}
