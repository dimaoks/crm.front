import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/data/repository/metadata_repository_impl.dart';
import 'package:platform_admin/data/repository/permission_repository_impl.dart';
import 'package:platform_admin/data/source/remote/metadata_remote_data_source_impl.dart';
import 'package:platform_admin/data/source/remote/permission_remote_data_source_impl.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class FieldCreatorScope extends StatelessWidget {
  const FieldCreatorScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FieldCreatorBloc(
        permissionRepository: PermissionRepositoryImpl(remoteDataSource: PermissionRemoteDataSourceImpl()),
        metadataRepository: MetadataRepositoryImpl(remoteDataSource: MetadataRemoteDataSourceImpl()),
      )..add(const FieldCreatorEvent.fetch()),
      child: child,
    );
  }
}
