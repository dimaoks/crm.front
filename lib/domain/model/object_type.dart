enum ObjectType {
  system,
  custom;

  String get name => switch (this) {
    ObjectType.system => 'System',
    ObjectType.custom => 'Custom',
  };

  static ObjectType from(bool isCustom) => switch (isCustom) {
    true => custom,
    false => system,
  };
}
