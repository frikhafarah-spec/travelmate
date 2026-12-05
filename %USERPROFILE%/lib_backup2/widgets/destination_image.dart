import 'package:flutter/material.dart';

class DestinationImage extends StatelessWidget {
  final String path;
  final double? height;

  const DestinationImage({super.key, required this.path, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        height: height,
        width: double.infinity,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: const Icon(Icons.landscape, size: 48),
      ),
    );
  }
}