import 'package:intl/intl.dart';

class DateHelper {
  DateHelper._();

  static String format(DateTime date) => DateFormat('dd MMM yyyy').format(date);
}
