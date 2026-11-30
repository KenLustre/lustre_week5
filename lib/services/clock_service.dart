import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../models/clock_city.dart';

class ClockService {
  static const cities = [
    ClockCity('Manila', 'Asia/Manila'),
    ClockCity('Tokyo', 'Asia/Tokyo'),
    ClockCity('New York', 'America/New_York'),
  ];

  static void init() => tzdata.initializeTimeZones();

  static tz.TZDateTime _now(ClockCity city) =>
      tz.TZDateTime.now(tz.getLocation(city.timezone));

  static String time(ClockCity city) =>
      DateFormat('hh:mm a').format(_now(city));

  static String date(ClockCity city) =>
      DateFormat('dd MMM yyyy').format(_now(city));
}
