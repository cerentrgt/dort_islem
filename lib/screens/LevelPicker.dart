import 'package:dort_islem/service/Level.dart';
import 'package:flutter/material.dart';

class LevelPicker extends StatelessWidget {
  const LevelPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Level>(
      valueListenable: selectedLevel,
      builder: (context, current, _) => Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        children: [
          for (final level in Level.values)
            ChoiceChip(
              label: Text(level.label),
              labelStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color:
                    level == current ? const Color(0xFF3D49B3) : Colors.white,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              backgroundColor: const Color(0xFF3D49B3),
              selectedColor: Colors.white,
              selected: level == current,
              onSelected: (_) => selectedLevel.value = level,
            ),
        ],
      ),
    );
  }
}
