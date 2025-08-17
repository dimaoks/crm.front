import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/object_type.dart';

class ObjectItem extends StatefulWidget {
  const ObjectItem({
    super.key,
    required this.item,
    required this.nameWidth,
    required this.apiNameWidth,
    required this.typeWidth,
    required this.descriptionWidth,
    required this.scrollPosition,
  });

  final ObjectMetadata item;
  final double nameWidth;
  final double apiNameWidth;
  final double typeWidth;
  final double descriptionWidth;

  final ValueNotifier<double> scrollPosition;

  @override
  State<ObjectItem> createState() => _ObjectItemState();
}

class _ObjectItemState extends State<ObjectItem> {
  late final _scrollController = ScrollController(initialScrollOffset: widget.scrollPosition.value);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<double>(
    valueListenable: widget.scrollPosition,
    builder: (context, position, child) {
      if (_scrollController.hasClients) _scrollController.jumpTo(position);

      return NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification notification) {
          if (notification is ScrollUpdateNotification) {
            if (notification.depth == 0) widget.scrollPosition.value = notification.metrics.pixels;
          }
          return false;
        },
        child: child ?? const SizedBox.shrink(),
      );
    },
    child: SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      child: Material(
        color: AppColorLight.foregroundWhite,
        child: InkWell(
          onTap: () => context.go('./${widget.item.id}'),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: widget.nameWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  child: Text(
                    widget.item.label,
                    style: AppTypography.pxH2.copyWith(color: AppColorLight.pxAction),
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
              SizedBox(
                width: widget.apiNameWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Text(widget.item.apiName, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
                ),
              ),
              SizedBox(
                width: widget.typeWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    spacing: 8,
                    children: [
                      switch (widget.item.type) {
                        ObjectType.system => Assets.icons.cube.svg(width: 18, height: 18),
                        ObjectType.custom => Assets.icons.shapes.svg(width: 18, height: 18),
                        ObjectType.unknown => const SizedBox.shrink(),
                      },
                      Expanded(
                        child: Text(
                          widget.item.type.name,
                          style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: widget.descriptionWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Text(
                    widget.item.description * 20,
                    style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
