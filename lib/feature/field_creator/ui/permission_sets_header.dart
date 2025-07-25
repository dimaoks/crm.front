import 'package:flutter/material.dart';

class PermissionSetsHeader extends StatelessWidget {
  const PermissionSetsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: Colors.grey.shade200),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          spacing: 8,
          children: [
            Expanded(child: Text('Permission Set')),
            SizedBox(width: 100, child: Center(child: Text('Read'))),
            SizedBox(width: 100, child: Center(child: Text('Write'))),
          ],
        ),
      ),
    );
  }
}
