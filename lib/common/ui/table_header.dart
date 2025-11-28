import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';

class TableHeader<T> extends StatefulWidget {
  const TableHeader({
    super.key,
    required this.headers,
    required this.cellBuilder,
    required this.scrollPosition,
    this.decoration = const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppColorLight.gray5)),
    ),
    this.withSeparators = true,
    this.height = 50,
  });

  final List<TableItemConfig<T>> headers;
  final Widget Function(T type) cellBuilder;

  final bool withSeparators;
  final ValueNotifier<double> scrollPosition;
  final BoxDecoration decoration;
  final double? height;

  @override
  State<TableHeader<T>> createState() => _TableHeaderState<T>();
}

class _TableHeaderState<T> extends State<TableHeader<T>> {
  late final _scrollController = ScrollController(initialScrollOffset: widget.scrollPosition.value);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<double>(
    valueListenable: widget.scrollPosition,
    child: Container(
      height: widget.height,
      decoration: widget.decoration,
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (int i = 0; i < widget.headers.length; i++) ...[
              widget.cellBuilder(widget.headers[i].type),
              if (widget.withSeparators)
                if (i < widget.headers.length - 1) const _VerticalDivider(),
            ],
          ],
        ),
      ),
    ),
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
  );
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) => Container(height: 16, width: 2, color: AppColorLight.gray5);
}
