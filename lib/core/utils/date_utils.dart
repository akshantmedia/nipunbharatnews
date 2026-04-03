import 'package:intl/intl.dart';

class AppDateUtils {
  static String readable(String isoDate) {
    final DateTime dt = DateTime.tryParse(isoDate)?.toLocal() ?? DateTime.now();
    return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
  }
}
