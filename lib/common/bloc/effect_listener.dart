import 'dart:async';

import 'package:flutter/material.dart';

typedef EffectPredicate<E> = bool Function(E effect);

class EffectListener<E> extends StatefulWidget {
  const EffectListener({super.key, required this.stream, required this.listener, this.listenWhen, this.child});

  final Stream<E> stream;
  final void Function(BuildContext context, E effect) listener;
  final EffectPredicate<E>? listenWhen;
  final Widget? child;

  @override
  State<EffectListener<E>> createState() => _EffectListenerState<E>();
}

class _EffectListenerState<E> extends State<EffectListener<E>> {
  StreamSubscription<E>? _sub;

  void _subscribe() {
    _sub = widget.stream.listen((e) {
      if (widget.listenWhen?.call(e) ?? true) {
        final ctx = context;
        if (ctx.mounted) widget.listener(ctx, e);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _subscribe();
  }

  @override
  void didUpdateWidget(covariant EffectListener<E> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.stream != widget.stream) {
      _sub?.cancel();
      _subscribe();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child ?? const SizedBox.shrink();
}
