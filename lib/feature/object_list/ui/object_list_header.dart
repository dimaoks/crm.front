import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class ObjectListHeader extends StatefulWidget {
  const ObjectListHeader({super.key, required this.headers, required this.scrollPosition});

  final List<(String, double)> headers;
  final ValueNotifier<double> scrollPosition;

  @override
  State<ObjectListHeader> createState() => _ObjectListHeaderState();
}

class _ObjectListHeaderState extends State<ObjectListHeader> {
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
      height: 50,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColorLight.gray5)),
      ),
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (int i = 0; i < widget.headers.length; i++) ...[
              _Header(width: widget.headers[i].$2, title: widget.headers[i].$1),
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

class _Header extends StatelessWidget {
  const _Header({required this.width, required this.title});

  final double width;
  final String title;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(title, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
    ),
  );
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) => Container(height: 16, width: 2, color: AppColorLight.gray5);
}
