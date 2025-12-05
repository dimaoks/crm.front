import 'package:platform_admin/common/localization/l10n.dart';

enum ReferenceTypePolicy {
  auto,
  restrict,
  setNull,
  cascade,
  setDefault,
  noAction;

  static List<ReferenceTypePolicy> get availablePolicies => [
    ReferenceTypePolicy.noAction,
    ReferenceTypePolicy.setNull,
    ReferenceTypePolicy.restrict,
    ReferenceTypePolicy.cascade,
  ];

  String get translate => switch (this) {
    ReferenceTypePolicy.auto => L10n.of('ADMIN_TOOL.PLATFORM.POLICY_AUTO'),
    ReferenceTypePolicy.restrict => L10n.of('ADMIN_TOOL.PLATFORM.POLICY_RESTRICT'),
    ReferenceTypePolicy.setNull => L10n.of('ADMIN_TOOL.PLATFORM.POLICY_SET_NULL'),
    ReferenceTypePolicy.cascade => L10n.of('ADMIN_TOOL.PLATFORM.POLICY_CASCADE'),
    ReferenceTypePolicy.setDefault => L10n.of('ADMIN_TOOL.PLATFORM.POLICY_SET_DEFAULT'),
    ReferenceTypePolicy.noAction => L10n.of('ADMIN_TOOL.PLATFORM.POLICY_NO_ACTION'),
  };

  String toJson() => switch (this) {
    setNull => 'set_null',
    auto => 'auto',
    restrict => 'restrict',
    cascade => 'cascade',
    noAction => 'no_action',
    setDefault => 'set_default',
  };

  static ReferenceTypePolicy fromJson(String json) => switch (json) {
    'set_null' => ReferenceTypePolicy.setNull,
    'auto' => ReferenceTypePolicy.auto,
    'restrict' => ReferenceTypePolicy.restrict,
    'cascade' => ReferenceTypePolicy.cascade,
    'no_action' => ReferenceTypePolicy.noAction,
    'set_default' => ReferenceTypePolicy.setDefault,
    _ => throw Exception('Unknown ReferenceTypePolicy: $json'),
  };
}
