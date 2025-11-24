import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/effect_listener.dart';
import 'package:platform_admin/common/bloc/effect_mixin.dart';

class BlocEffectListener<B extends BlocBase<S>, E, S> extends StatelessWidget {
  const BlocEffectListener({super.key, required this.listener, this.listenWhen, this.child});

  final void Function(BuildContext context, E effect) listener;
  final EffectPredicate<E>? listenWhen;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<B>();

    assert(bloc is HasEffects<E>, 'B must implement HasEffects<$E>');

    final effects = (bloc as HasEffects<E>).effects;

    return EffectListener<E>(stream: effects, listener: listener, listenWhen: listenWhen, child: child);
  }
}
