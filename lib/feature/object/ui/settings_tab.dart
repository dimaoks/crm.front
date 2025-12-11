import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_outlined_button.dart';
import 'package:platform_admin/common/ui/platform_text_field_with_label.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/feature/object/bloc/object_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_event.dart';
import 'package:platform_admin/feature/object/bloc/object_settings_keys.dart';
import 'package:platform_admin/feature/object/bloc/object_state.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_bloc.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_event.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key, required this.object});

  final ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool> object;

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  late final TextEditingController _labelController = TextEditingController(text: widget.object.value.label);
  late final TextEditingController _apiNameController = TextEditingController(text: widget.object.value.apiName);
  late final TextEditingController _descriptionController = TextEditingController(
    text: widget.object.value.description,
  );

  @override
  void dispose() {
    _apiNameController.dispose();
    super.dispose();
  }

  VoidCallback? _onCancelPressed(ObjectState state) {
    if (state is! LoadedObjectState) return null;

    if (state.object.isCreating) return () => context.pop();

    return () => context.read<ObjectBloc>().add(const ObjectEvent.cancelSettingsChanges());
  }

  VoidCallback? _onSavePressed(ObjectState state) {
    if (state is! LoadedObjectState) return null;
    if (!state.object.valid) return null;

    if (state.object.isCreating) return () => context.read<ObjectBloc>().add(const ObjectEvent.createObject());

    return () => context.read<ObjectBloc>().add(const ObjectEvent.saveSettings());
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<ObjectBloc, ObjectState>(
    listenWhen: (previous, current) => previous.maybeMap(
      orElse: () => false,
      loaded: (previous) => current.maybeMap(
        orElse: () => false,
        loaded: (current) =>
            previous.object is ModificationDecoratorEdited && current.object is ModificationDecoratorNotEdited ||
            current.object is ModificationDecoratorCreating,
      ),
    ),
    listener: (context, state) {
      if (state is LoadedObjectState) {
        if (state.object.isCreating) {
          _apiNameController.text = state.object.value.apiName;
        } else {
          _labelController.text = state.object.value.label;
          _apiNameController.text = state.object.value.apiName;
          _descriptionController.text = state.object.value.description;

          context.read<ObjectListBloc>().add(const ObjectListEvent.fetch());
        }
      }
    },
    builder: (context, state) => Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: SizedBox(
            width: 665,
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text(
                      L10n.of('ADMIN_TOOL.PLATFORM.OBJECT_SETTINGS', {'label': widget.object.value.label}),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                PlatformOutlinedButton(
                  label: L10n.of('ADMIN_TOOL.PLATFORM.CANCEL'),
                  onPressed: _onCancelPressed(state),
                ),
                const SizedBox(width: 10),
                PlatformFilledButton(label: L10n.of('ADMIN_TOOL.PLATFORM.SAVE'), onPressed: _onSavePressed(state)),
              ],
            ),
          ),
        ),
        Container(
          width: 665,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColorLight.foregroundWhite,
            border: Border.all(color: AppColorLight.pxSubtleShadeBorders),
            borderRadius: BorderRadius.circular(7),
            boxShadow: const [BoxShadow(color: Color(0x1A020242), blurRadius: 48, offset: Offset(0, 4))],
          ),
          child: Column(
            spacing: 16,
            children: [
              PlatformTextFieldWithLabel(
                label: L10n.of('ADMIN_TOOL.PLATFORM.LABEL'),
                required: true,
                maxLength: 60,

                controller: _labelController,
                hasError: state.maybeMap(
                  loaded: (state) => state.object.getError(key: ObjectSettingsKeys.label) ?? false,
                  orElse: () => false,
                ),
                onChanged: (value) => context.read<ObjectBloc>().add(ObjectEvent.updateLabel(label: value)),
              ),
              PlatformTextFieldWithLabel(
                label: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME'),
                notificationMessage: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME_COPIED'),
                required: false,
                canCopy: true,
                readOnly: true,
                controller: _apiNameController,
              ),
              PlatformTextFieldWithLabel(
                label: L10n.of('ADMIN_TOOL.PLATFORM.DESCRIPTION'),
                minLines: 4,
                maxLines: 16,
                maxLength: 4096,
                controller: _descriptionController,
                onChanged: (value) => context.read<ObjectBloc>().add(ObjectEvent.updateDescription(description: value)),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
