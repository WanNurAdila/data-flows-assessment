import 'dart:math' show Random;

import 'package:data_flows_assessment/gen/assets.gen.dart';
import 'package:flutter/material.dart';

enum CardTextMode { full, preview, randomize }

class ItemCard extends StatelessWidget {
  final bool? isSale;
  final CardTextMode textMode;
  const ItemCard({
    super.key,
    this.textMode = CardTextMode.preview,
    this.isSale,
  });

  @override
  Widget build(BuildContext context) {
    const text = 'Lorem ipsum dolor sit amet consectetur adipiscing elit.';

    final resolvedMode = textMode == .randomize
        ? (Random().nextBool() ? CardTextMode.full : CardTextMode.preview)
        : textMode;

    final isFullText = resolvedMode == .full;

    final displayText = isFullText ? List.filled(3, text).join() : text;

    final sale = (isSale ?? false) ? Random().nextBool() : false;

    return Card(
        margin: EdgeInsets.zero,  
      clipBehavior: .hardEdge,
      color: Colors.white,
      shadowColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      child: SizedBox(
        width: 180,
        child: Column(
          children: [
            Stack(
              alignment: .topRight,
              children: [
                Assets.image.image(height: 180, width: 180),
                if (sale)
                  Padding(
                    padding: const .all(9),
                    child: Assets.a50.image(height: 48),
                  ),
              ],
            ),
            Padding(
              padding: const .all(12),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const Text(
                    'Lorem Ipsum',
                    style: TextStyle(fontSize: 12, color: Color(0xff707070)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    displayText,
                    maxLines: 5,
                    style: const TextStyle(fontSize: 14, fontWeight: .bold),
                  ),
                  if (sale)
                    const Text(
                      'RM100.00',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xff707070),
                        decoration: .lineThrough,
                      ),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    sale ? 'RM50.00' : 'RM100.00',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xff00894D),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
