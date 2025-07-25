import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';

class SelectFieldBody extends StatelessWidget {
  const SelectFieldBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<FieldCreatorBloc, FieldCreatorState, List<FieldType>>(
      selector: (state) => state.fieldTypes,
      builder: (context, fieldTypes) => ListView.builder(
        itemBuilder: (_, i) => ListTile(
          title: Text(switch (fieldTypes[i]) {
            FieldType.plainText => 'Plain Text Field',
            FieldType.email => 'Email Field',
            FieldType.phone => 'Phone Field',
          }),
          onTap: () =>
              context.read<FieldCreatorBloc>().add(FieldCreatorEvent.selectFieldType(fieldType: fieldTypes[i])),
        ),
        itemCount: fieldTypes.length,
      ),
    );
  }
}
