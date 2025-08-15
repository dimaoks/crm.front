import 'package:platform_admin/common/gen/assets.gen.dart';

enum FieldType {
  plainText,
  email,
  phone,
  url,
  textArea,
  richText,
  integer,
  decimal,
  reference,
  singleSelect,
  multiSelect,
  boolean,
  date,
  dateTime,
  time;
  // formula,
  // file,

  String get label => switch (this) {
    FieldType.plainText => 'Plain Text',
    FieldType.email => 'Email',
    FieldType.phone => 'Phone',
    FieldType.url => 'URL',
    FieldType.textArea => 'Text Area',
    FieldType.richText => 'Rich Text',
    FieldType.integer => 'Integer',
    FieldType.decimal => 'Decimal',
    FieldType.reference => 'Lookup',
    FieldType.singleSelect => 'Single Select',
    FieldType.multiSelect => 'Multi Select',
    FieldType.boolean => 'Boolean',
    FieldType.date => 'Date',
    FieldType.time => 'Time',
    FieldType.dateTime => 'Date and time',
  };

  SvgGenImage get icon => switch (this) {
    FieldType.plainText => Assets.icons.textbox,
    FieldType.email => Assets.icons.at,
    FieldType.phone => Assets.icons.phone,
    FieldType.url => Assets.icons.link,
    FieldType.textArea => Assets.icons.article,
    FieldType.richText => Assets.icons.textT,
    FieldType.integer => Assets.icons.numberZero,
    FieldType.decimal => Assets.icons.numberDecimal,
    FieldType.reference => Assets.icons.listMagnifyingGlass,
    FieldType.singleSelect => Assets.icons.listCheck,
    FieldType.multiSelect => Assets.icons.listChecks,
    FieldType.boolean => Assets.icons.toggleRight,
    FieldType.date => Assets.icons.calendarDots,
    FieldType.dateTime => Assets.icons.calendarClock,
    FieldType.time => Assets.icons.clock,
  };
}
