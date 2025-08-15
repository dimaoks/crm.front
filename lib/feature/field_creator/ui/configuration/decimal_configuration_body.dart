import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/platform_dropdown_field.dart';
import 'package:platform_admin/common/ui/platform_text_field.dart';
import 'package:platform_admin/domain/model/currency_code.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class DecimalConfigurationBody extends StatelessWidget {
  const DecimalConfigurationBody({super.key, required this.configuration});

  final DecimalFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) {
    return BaseConfigurationBody(
      configuration: configuration,
      additionalFields: [
        Row(
          spacing: 16,
          children: [
            Expanded(
              child: PlatformTextField(
                maxLines: 1,
                initialValue: configuration.displayFormat.precision.toString(),
                onChanged: (value) =>
                    context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updatePrecision(precision: value)),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                required: true,
                hasError: configuration.errors[Field.precision] ?? false,
                label: 'Precision',
              ),
            ),
            Expanded(
              child: PlatformTextField(
                maxLines: 1,
                initialValue: configuration.displayFormat.scale.toString(),
                required: true,
                onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateScale(scale: value)),
                keyboardType: TextInputType.number,
                hasError: configuration.errors[Field.scale] ?? false,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                label: 'Scale',
              ),
            ),
          ],
        ),
        Row(
          spacing: 16,
          children: [
            Expanded(
              child: PlatformDropdownField(
                onChanged: (value) {
                  if (value == null) return;
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateDisplayFormat(displayFormat: value));
                },
                required: true,
                value: configuration.displayFormat,
                label: 'Display format',
                items: [DisplayFormat.decimal(), DisplayFormat.currency()],
                itemBuilder: (DisplayFormat item) =>
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7), child: Text(item.name)),
                labelBuilder: (DisplayFormat? item) => item?.name ?? '',
              ),
            ),
            Expanded(
              child: AnimatedCrossFade(
                firstChild: PlatformDropdownField(
                  onChanged: (value) {
                    if (value == null) return;
                    context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateCurrencyCode(currencyCode: value));
                  },
                  required: true,
                  value: switch (configuration.displayFormat) {
                    CurrencyDisplayFormat(:final currencyCode) => currencyCode,
                    DecimalDisplayFormat() => null,
                  },
                  label: 'Currency code',
                  items: CurrencyCode.values,
                  itemBuilder: (CurrencyCode item) =>
                      Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7), child: Text(item.name)),
                  labelBuilder: (CurrencyCode? item) => item?.name ?? '',
                ),
                secondChild: SizedBox.shrink(),
                crossFadeState: configuration.displayFormat is CurrencyDisplayFormat
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                duration: Durations.medium1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
