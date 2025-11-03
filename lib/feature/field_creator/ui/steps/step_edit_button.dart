import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';

class StepEditButton extends StatelessWidget {
  const StepEditButton({super.key, this.onEdit});

  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onEdit,
    child: Padding(padding: const EdgeInsets.all(4), child: Assets.icons.pencil.svg(width: 18, height: 18)),
  );
}
