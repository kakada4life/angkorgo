import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// The "All / See / Eat / Do" pill row. [selected] is the index of the
/// active tab; [onSelected] fires with the tapped index.
class CategoryTabs extends StatelessWidget {
  static const labels = ['All', 'See', 'Eat', 'Do'];

  final int selected;
  final ValueChanged<int> onSelected;

  const CategoryTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(labels.length, (i) {
        final isActive = i == selected;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () => onSelected(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? AppColors.saffron400 : Colors.transparent,
                border: Border.all(
                  color: isActive ? AppColors.saffron400 : AppColors.line,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                labels[i],
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isActive ? Colors.white : AppColors.inkSoft,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
