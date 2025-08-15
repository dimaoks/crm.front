enum OnDeleteAction {
  setNull,
  cascade,
  restrict,
  noAction;

  String toJson() => switch (this) {
    setNull => 'SET_NULL',
    cascade => 'CASCADE',
    restrict => 'RESTRICT',
    noAction => 'NO_ACTION',
  };
}
