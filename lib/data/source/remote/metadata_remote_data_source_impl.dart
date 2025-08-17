import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/domain/source/remote/metadata_remote_data_source.dart';

final List<ObjectMetadataDto> _mockObjects = [
  const ObjectMetadataDto(
    id: '1',
    label: 'Account',
    apiName: 'Account__c',
    type: 'Custom',
    description: 'Account object',
  ),
  const ObjectMetadataDto(
    id: '2',
    label: 'Contact',
    apiName: 'Contact__c',
    type: 'Custom',
    description: 'Contact object',
  ),
  const ObjectMetadataDto(id: '3', label: 'Lead', apiName: 'Lead__c', type: 'System', description: 'Lead object'),
  const ObjectMetadataDto(
    id: '4',
    label: 'Opportunity',
    apiName: 'Opportunity__c',
    type: 'Custom',
    description: 'Opportunity object',
  ),
  const ObjectMetadataDto(id: '5', label: 'Case', apiName: 'Case__c', type: 'Custom', description: 'Case object'),
  const ObjectMetadataDto(id: '6', label: 'Task', apiName: 'Task__c', type: 'System', description: 'Task object'),
  const ObjectMetadataDto(id: '7', label: 'Event', apiName: 'Event__c', type: 'Custom', description: 'Event object'),
  const ObjectMetadataDto(
    id: '8',
    label: 'Product',
    apiName: 'Product__c',
    type: 'System',
    description: 'Product object',
  ),
  const ObjectMetadataDto(
    id: '9',
    label: 'PriceBook',
    apiName: 'PriceBook__c',
    type: 'System',
    description: 'PriceBook object',
  ),
  const ObjectMetadataDto(id: '10', label: 'Quote', apiName: 'Quote__c', type: 'Custom', description: 'Quote object'),
  const ObjectMetadataDto(id: '11', label: 'Asset', apiName: 'Asset__c', type: 'Custom', description: 'Asset object'),
  const ObjectMetadataDto(
    id: '12',
    label: 'Campaign',
    apiName: 'Campaign__c',
    type: 'Custom',
    description: 'Campaign object',
  ),
  const ObjectMetadataDto(id: '13', label: 'User', apiName: 'User__c', type: 'System', description: 'User object'),
  const ObjectMetadataDto(
    id: '14',
    label: 'Contract',
    apiName: 'Contract__c',
    type: 'Custom',
    description: 'Contract object',
  ),
  const ObjectMetadataDto(
    id: '15',
    label: 'Solution',
    apiName: 'Solution__c',
    type: 'System',
    description: 'Solution object',
  ),
];

final class MetadataRemoteDataSourceImpl implements MetadataRemoteDataSource {
  const MetadataRemoteDataSourceImpl();

  @override
  Future<List<ObjectMetadataDto>> getObjects() async {
    await Future.delayed(const Duration(seconds: 4));
    return _mockObjects;
  }
}
