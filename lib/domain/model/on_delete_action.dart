enum OnDeleteAction {
  setNull;

  String toJson() => switch (this) {
    setNull => 'SET_NULL',
  };
}
