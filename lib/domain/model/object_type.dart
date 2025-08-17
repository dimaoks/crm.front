enum ObjectType {
  system,
  custom,
  unknown;

  String get name => switch (this) {
    ObjectType.system => 'System',
    ObjectType.custom => 'Custom',
    ObjectType.unknown => 'Unknown',
  };

  static ObjectType from(String value) => switch (value) {
    'System' => system,
    'Custom' => custom,
    _ => unknown,
  };
}
