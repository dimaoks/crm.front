import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/common/bloc/bloc_effect_listener.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_effect.dart';
import 'package:platform_admin/feature/object/bloc/object_event.dart';
import 'package:platform_admin/feature/object/bloc/object_state.dart';
import 'package:platform_admin/feature/object/di/object_module.dart';

class ObjectScope extends StatefulWidget {
  const ObjectScope({super.key, required this.child, required this.objectApiName, required this.valueChanged});

  final Widget child;
  final String? objectApiName;
  final VoidCallback valueChanged;

  @override
  State<ObjectScope> createState() => _ObjectScopeState();
}

class _ObjectScopeState extends State<ObjectScope> {
  final _objectDiModule = const ObjectModule();

  @override
  void initState() {
    _objectDiModule.registerScope();
    super.initState();
  }

  @override
  void dispose() {
    _objectDiModule.unregisterScope();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (ctx) => ObjectBloc(
      metadataRepository: _objectDiModule.get<MetadataRepository>(),
      notificationBloc: ctx.read<AppNotificationBloc>(),
    )..add(ObjectEvent.fetch(objectApiName: widget.objectApiName)),
    child: BlocListener<ObjectBloc, ObjectState>(
      listenWhen: (previous, current) => previous.maybeMap(
        orElse: () => false,
        loaded: (previous) => current.maybeMap(
          orElse: () => false,
          loaded: (current) =>
              previous.object is ModificationDecoratorEdited &&
              current.object is ModificationDecoratorNotEdited &&
              previous.object.value != current.object.value,
        ),
      ),
      listener: (context, state) {
        if (state is LoadedObjectState) {
          widget.valueChanged();
        }
      },
      child: BlocEffectListener<ObjectBloc, ObjectEffect, ObjectState>(
        listener: (context, effect) {
          if (effect is ObjectCreatedEffect) {
            context.go('/object/${effect.apiName}');
          }
        },
        child: widget.child,
      ),
    ),
  );
}
