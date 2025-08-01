import 'package:intl/intl.dart';

class Formatting {
  static String formatDatetimeToString(DateTime dateString) {
    return DateFormat("MMM d yyyy").format(dateString);
  }
}
