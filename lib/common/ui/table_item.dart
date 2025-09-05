import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';

class TableItem<T> extends StatefulWidget {
  const TableItem({
    super.key,
    required this.config,
    required this.itemBuilder,
    required this.scrollPosition,
    this.onPressed,
    this.selected = false,
    this.fillColor,
  });

  final Widget Function(T type) itemBuilder;
  final bool selected;

  final WidgetStateColor? fillColor;
  final List<TableItemConfig<T>> config;
  final VoidCallback? onPressed;

  final ValueNotifier<double> scrollPosition;

  @override
  State<TableItem<T>> createState() => _TableItemState<T>();
}

class _TableItemState<T> extends State<TableItem<T>> {
  late final _scrollController = ScrollController(initialScrollOffset: widget.scrollPosition.value);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Color? _getFillColor(Set<WidgetState> states) {
    if (widget.fillColor != null) {
      return widget.fillColor?.resolve(states);
    }

    if (widget.selected) return AppColorLight.pxSemiAccent;
    return AppColorLight.foregroundWhite;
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
        color: _getFillColor({if (widget.selected) WidgetState.selected}),
        child: InkWell(
          onTap: widget.onPressed,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final item in widget.config) SizedBox(width: item.width, child: widget.itemBuilder(item.type)),
            ],
          ),
        ),
      ),
    ),
  );
}
