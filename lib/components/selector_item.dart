import 'package:flutter/material.dart';

class SelectorItem extends StatefulWidget {
  final String name;
  final String imagePath;
  final bool isSelected;

  const SelectorItem({
    super.key,
    required this.name,
    required this.imagePath,
    required this.isSelected,
  });

  @override
  State<SelectorItem> createState() => _SelectorItemState();
}

class _SelectorItemState extends State<SelectorItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border.all(
            width: widget.isSelected ? 12 : 2,
            color: const Color(0x74E8E2B7),
          ),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 42),
            Image.asset(widget.imagePath),
            Text(widget.name, style: Theme.of(context).textTheme.titleSmall),
          ],
        ),
      ),
    );
  }
}
