import 'package:intl/intl.dart';

extension DateExtension on DateTime {
  String get serverDateFormat => this.yyyy_mm_dd;

  String get MMMM_yyyy => DateFormat('MMMM yyyy').format(this);

  String get hh_mm_a => DateFormat('hh:mm a').format(this);

  String get yyyy_mm_dd => DateFormat('yyyy-MM-dd').format(this);

  String get dd_mm_yyyy => DateFormat('dd-MM-yyyy').format(this);

  String get dd_MMMM_yyyy => DateFormat('dd MMMM yyyy').format(this);

  String get dd_MMMM_yyyy_hh_mm_a => DateFormat('dd MMMM yyyy - hh:mm a').format(this);

  String get dd_MMM_yyyy => DateFormat('dd MMM yyyy').format(this);

  String get toYMDString => '$year-${month < 10 ? '0$month' : month}-${day < 10 ? '0$day' : day}';
}
