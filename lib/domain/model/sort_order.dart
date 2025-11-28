enum SortOrder {
  ascending,
  descending;

  SortOrder toggle() => this == SortOrder.ascending ? SortOrder.descending : SortOrder.ascending;
}
