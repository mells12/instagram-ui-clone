import 'package:flutter/material.dart';

class ProfileTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const ProfileTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  static const _icons = [Icons.grid_on, Icons.smart_display_outlined, Icons.person_pin_outlined];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).textTheme.bodyLarge?.color;
    final inactive = Theme.of(context).textTheme.bodySmall?.color;

    return Row(
      children: List.generate(_icons.length, (index) {
        final selected = index == selectedIndex;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(index),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: selected ? (color ?? Colors.black) : Colors.transparent,
                    width: 1.5,
                  ),
                ),
              ),
              child: Icon(
                _icons[index],
                color: selected ? color : inactive,
              ),
            ),
          ),
        );
      }),
    );
  }
}
