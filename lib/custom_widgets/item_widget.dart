
import 'package:flutter/material.dart';
import '../model/items.dart';

class MenuCard extends StatelessWidget {
  final MenuItem item;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final bool isDarkMode =
        Theme.of(context).brightness == Brightness.dark;

    final Color cardColor = Theme.of(context).colorScheme.surface;

    final Color textColor = Theme.of(context).colorScheme.onSurface;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withOpacity(0.20)
                : Colors.black.withOpacity(0.07),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),

        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Icon(
                item.icon,
                size: 64,
                color: item.color,
              ),

              const SizedBox(height: 14),

              Text(
                item.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
