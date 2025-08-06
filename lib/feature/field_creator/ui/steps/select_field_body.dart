import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';

class SelectFieldBody extends StatelessWidget {
  const SelectFieldBody({super.key});

  bool buildWhen(FieldCreatorState previous, FieldCreatorState current) {
    return previous.fieldTypes != current.fieldTypes || previous.step != current.step;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
      buildWhen: buildWhen,
      builder: (context, state) => AnimatedSwitcher(
        duration: Durations.medium4,
        child: state.step is SelectField
            ? _EditView(fieldTypes: state.fieldTypes)
            : _PreviewView(configuration: state.step.fieldConfiguration),
      ),
    );
  }
}

class _EditView extends StatelessWidget {
  const _EditView({required this.fieldTypes});

  final List<FieldType> fieldTypes;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
              child: Text('Select a field type to create', style: textTheme.titleLarge),
            ),
            ...fieldTypes.map(
              (fieldType) => ListTile(
                title: Text(switch (fieldType) {
                  FieldType.plainText => 'Plain Text Field',
                  FieldType.email => 'Email Field',
                  FieldType.phone => 'Phone Field',
                  FieldType.url => 'URL Field',
                  FieldType.textArea => 'Text Area Field',
                  FieldType.richText => 'Rich Text Field',
                  FieldType.integer => 'Integer Field',
                  FieldType.boolean => 'Boolean Field',
                  FieldType.date => 'Date Field',
                  FieldType.dateTime => 'Date Time Field',
                  FieldType.time => 'Time Field',
                  FieldType.reference => 'Reference Field',
                  FieldType.singleSelect => 'Single Select Field',
                  FieldType.multiSelect => 'Multi Select Field',
                }),
                onTap: () =>
                    context.read<FieldCreatorBloc>().add(FieldCreatorEvent.selectFieldType(fieldType: fieldType)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewView extends StatelessWidget {
  const _PreviewView({required this.configuration});

  final FieldConfiguration? configuration;

  @override
  Widget build(BuildContext context) {
    final conf = configuration;
    if (conf == null) return Text('Unknown Field');

    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  spacing: 8,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 100, child: Text('Type', style: textTheme.titleMedium)),
                        Text(conf.type, style: textTheme.bodyMedium),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 100, child: Text('Subtype', style: textTheme.titleMedium)),
                        Text(conf.subtype, style: textTheme.bodyMedium),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.editSelectedField()),
                icon: const Icon(Icons.edit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
