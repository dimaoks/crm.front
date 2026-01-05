import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_shadows.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_date_field_with_label.dart';
import 'package:platform_admin/common/ui/platform_dropdown_field.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_outlined_button.dart';
import 'package:platform_admin/common/ui/platform_text_field_with_label.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model_status.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_bloc.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_event.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_state.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_keys.dart';
import 'package:platform_admin/feature/territory_model_creator/di/territory_model_creator_scope.dart';

class TerritoryModelCreatorScreen extends StatefulWidget {
  const TerritoryModelCreatorScreen({super.key});

  @override
  State<TerritoryModelCreatorScreen> createState() => _TerritoryModelCreatorScreenState();

  static Future<void> show({required BuildContext context, TerritoryModel? territory}) => showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    useRootNavigator: false,
    builder: (_) => BlocProvider.value(
      value: context.read<AppNotificationBloc>(),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Align(
          alignment: Alignment.centerRight,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.4,
            height: MediaQuery.of(context).size.height,
            padding: const EdgeInsets.only(right: 16, top: 16, bottom: 16),
            decoration: const BoxDecoration(boxShadow: AppShadows.overlayBoxShadow),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TerritoryModelCreatorScope(territory: territory, child: const TerritoryModelCreatorScreen()),
            ),
          ),
        ),
      ),
    ),
  );
}

class _TerritoryModelCreatorScreenState extends State<TerritoryModelCreatorScreen> {
  static const _iconSize = 14.0;
  static const _iconColorFilter = ColorFilter.mode(AppColorLight.gray3, BlendMode.srcIn);

  late final TextEditingController _labelController;
  late final TextEditingController _apiNameController;

  @override
  void initState() {
    final state = context.read<TerritoryModelCreatorBloc>().state;
    _labelController = TextEditingController(text: state.territoryModel.value.name);
    _apiNameController = TextEditingController(text: state.territoryModel.value.apiName);
    super.initState();
  }

  @override
  void dispose() {
    _labelController.dispose();
    _apiNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: BlocBuilder<TerritoryModelCreatorBloc, TerritoryModelCreatorState>(
      builder: (context, state) => BlocListener<TerritoryModelCreatorBloc, TerritoryModelCreatorState>(
        listenWhen: (previous, current) =>
            previous.territoryModel.value.apiName != current.territoryModel.value.apiName,
        listener: (BuildContext context, TerritoryModelCreatorState state) {
          _apiNameController.text = state.territoryModel.value.apiName;
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      state.territoryModel.maybeMap(
                        orElse: () => L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_EDIT_MODEL'),
                        creating: (step) => L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_ADD_MODEL'),
                      ),
                      style: GoogleFonts.ibmPlexSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColorLight.gray2,
                      ),
                    ),
                  ),
                  PlatformOutlinedButton(
                    label: L10n.of('ADMIN_TOOL.PLATFORM.CANCEL'),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 8),
                  PlatformFilledButton(
                    label: state.territoryModel.maybeMap(
                      orElse: () => L10n.of('ADMIN_TOOL.PLATFORM.SAVE'),
                      creating: (step) => L10n.of('ADMIN_TOOL.PLATFORM.CREATE'),
                    ),
                    onPressed: state.isSaveAvailable
                        ? () {
                            state.territoryModel.isCreating
                                ? context.read<TerritoryModelCreatorBloc>().add(const CreateEvent())
                                : context.read<TerritoryModelCreatorBloc>().add(const UpdateEvent());
                            Navigator.of(context).pop();
                          }
                        : null,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 16,
                children: [
                  PlatformTextFieldWithLabel(
                    label: L10n.of('ADMIN_TOOL.PLATFORM.LABEL'),
                    required: true,
                    maxLength: 60,
                    controller: _labelController,
                    hasError: state.territoryModel.getError(key: TerritoryModelKeys.name) ?? false,
                    onChanged: (value) => context.read<TerritoryModelCreatorBloc>().add(UpdateNameEvent(value)),
                  ),
                  PlatformTextFieldWithLabel(
                    label: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME'),
                    notificationMessage: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME_COPIED'),
                    required: false,
                    canCopy: true,
                    readOnly: true,
                    controller: _apiNameController,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 160,
                        child: PlatformDateFieldWithLabel(
                          label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_DATE_STARTED'),
                          required: true,
                          initialDate: state.territoryModel.value.dateStart,
                          firstDate: TerritoryModelCreatorState.minDate,
                          lastDate: TerritoryModelCreatorState.maxDate,
                          hasError: state.territoryModel.getError(key: TerritoryModelKeys.startDate) ?? false,
                          onChanged: (value) =>
                              context.read<TerritoryModelCreatorBloc>().add(UpdateStartDateEvent(value)),
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 160,
                        child: PlatformDateFieldWithLabel(
                          label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_DATE_ENDED'),
                          required: true,
                          initialDate: state.territoryModel.value.dateEnd,
                          firstDate: state.territoryModel.value.dateStart != null
                              ? state.territoryModel.value.dateStart!.add(const Duration(days: 1))
                              : TerritoryModelCreatorState.minDate.add(const Duration(days: 1)),
                          lastDate: TerritoryModelCreatorState.maxDate,
                          hasError: state.territoryModel.getError(key: TerritoryModelKeys.endDate) ?? false,
                          onChanged: (value) =>
                              context.read<TerritoryModelCreatorBloc>().add(UpdateEndDateEvent(value)),
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                  PlatformDropdownField<TerritoryModelStatus>(
                    items: TerritoryModelStatus.availableStatuses,
                    value: state.territoryModel.value.status,
                    hintText: L10n.of('ADMIN_TOOL.PLATFORM.SELECT_OPTION'),
                    label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_STATUS'),
                    labelBuilder: (item) => item?.translate,
                    required: false,
                    onChanged: (value) {
                      if (value != null) {
                        context.read<TerritoryModelCreatorBloc>().add(UpdateStatusEvent(value));
                      }
                    },
                    itemBuilder: (item) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      child: Row(
                        spacing: 4,
                        children: [
                          (item == TerritoryModelStatus.active ? Assets.icons.play : Assets.icons.pause).svg(
                            width: _iconSize,
                            height: _iconSize,
                            colorFilter: _iconColorFilter,
                          ),
                          Text(item.translate, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
