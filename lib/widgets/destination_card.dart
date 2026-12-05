import 'package:flutter/material.dart';
import '../models/destination.dart';
import 'destination_image.dart';

class DestinationCard extends StatelessWidget {
  final Destination destination;
  final bool isGrid;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onDoubleTap;

  const DestinationCard({
    super.key,
    required this.destination,
    required this.isGrid,
    required this.onTap,
    required this.onLongPress,
    required this.onDoubleTap,
  });

  Widget _statusIcons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (destination.isPriority)
            const Icon(Icons.flag, size: 16, color: Colors.orangeAccent),
          Icon(
            destination.isFavorite ? Icons.favorite : Icons.favorite_border,
            size: 16,
            color: destination.isFavorite ? Colors.redAccent : Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _gridLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              DestinationImage(path: destination.imagePath),
              Positioned(top: 8, right: 8, child: _statusIcons()),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                destination.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '${destination.country} · ${destination.category.label}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _listLayout() {
    return SizedBox(
      height: 96,
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: DestinationImage(path: destination.imagePath),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text('${destination.country} · ${destination.category.label}'),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      Text(' ${destination.rating}'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _statusIcons(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        child: isGrid ? _gridLayout() : _listLayout(),
      ),
    );
  }
}