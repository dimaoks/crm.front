import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/domain/source/remote/metadata_remote_data_source.dart';

final List<ObjectMetadataDto> _mockObjects = [
  const ObjectMetadataDto(label: 'Account', apiName: 'Account__c'),
  const ObjectMetadataDto(label: 'Contact', apiName: 'Contact__c'),
  const ObjectMetadataDto(label: 'Lead', apiName: 'Lead__c'),
  const ObjectMetadataDto(label: 'Opportunity', apiName: 'Opportunity__c'),
  const ObjectMetadataDto(label: 'Case', apiName: 'Case__c'),
  const ObjectMetadataDto(label: 'Task', apiName: 'Task__c'),
  const ObjectMetadataDto(label: 'Event', apiName: 'Event__c'),
  const ObjectMetadataDto(label: 'Product', apiName: 'Product__c'),
  const ObjectMetadataDto(label: 'PriceBook', apiName: 'PriceBook__c'),
  const ObjectMetadataDto(label: 'Quote', apiName: 'Quote__c'),
  const ObjectMetadataDto(label: 'Asset', apiName: 'Asset__c'),
  const ObjectMetadataDto(label: 'Campaign', apiName: 'Campaign__c'),
  const ObjectMetadataDto(label: 'User', apiName: 'User__c'),
  const ObjectMetadataDto(label: 'Contract', apiName: 'Contract__c'),
  const ObjectMetadataDto(label: 'Solution', apiName: 'Solution__c'),
];

final class MetadataRemoteDataSourceImpl implements MetadataRemoteDataSource {
  const MetadataRemoteDataSourceImpl();

  @override
  Future<List<ObjectMetadataDto>> getObjects() async {
    return _mockObjects;
  }
}
