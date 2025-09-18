enum DeployAction {
  create,
  update,
  delete;

  String get key => switch (this) {
    DeployAction.create => 'create',
    DeployAction.update => 'update',
    DeployAction.delete => 'delete',
  };
}
