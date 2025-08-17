/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:intl/intl.dart';

extension StringUtils on String {
  /// Created By: Amjad Jamali on 10-Sep-2023
  bool equalsIgnoreCase(String b) => (replaceAll(' ', '')).toLowerCase() == (b.replaceAll(' ', '')).toLowerCase();

  /// Created By: Amjad Jamali on 02-Oct-2023
  int get toInt => toDouble.ceil();

  /// Created By: Amjad Jamali on 02-Oct-2023
  double get toDouble => double.tryParse(this) ?? 0.0;

  /// Created By: Amjad Jamali on 02-Oct-2023
  String get inRupee {
    final chars = split('');
    String newString = '';
    for (int i = chars.length - 1; i >= 0; i--) {
      if ((chars.length - 1 - i) % 3 == 0 && i != chars.length - 1) {
        newString = ",$newString";
      }
      newString = chars[i] + newString;
    }
    return "Rs. $newString";
  }

  /// Created By: Amjad Jamali on 09-Oct-2023
  String get formatDate {
    DateTime? dateTime = DateTime.tryParse(this);
    if (dateTime != null) {
      return DateFormat('dd-MM-yyyy').format(dateTime);
    }
    return replaceAll('/', '-');
  }

  String get formatDateWithDays {
    DateTime? dateTime = parseToDateTime;
    if(dateTime!=null) {
      return DateFormat('dd-MMM-yyyy hh:mm a').format(dateTime);
    }
    return this;
  }

  /// Created By: Amjad Jamali on 29-May-2024
  DateTime? get parseToDateTime {
    DateTime? dateTime = DateTime.tryParse(this) ??
        DateFormat('dd-MM-yyyy HH:mm:ss').tryParse(replaceAll('/', '-')) ??
        DateFormat('dd-MM-yyyy').tryParse(replaceAll('/', '-'))/* ??
        DateTime.now()*/;

    return dateTime;
  }


  String get formatSpentTime2 {
    DateTime? date = parseToDateTime;
    if(date == null) return this;

    final difference = DateTime.now().difference(date);

    int days = difference.inDays;

    if(days > 0) {
      if (days > 365) {
        return '${days ~/ 365}y ago';
      } else if (days > 30) {
        return '${days ~/ 30}m ago';
      } else if (days > 7) {
        return '${days ~/ 7}w ago';
      } else if (days == 1) {
        return 'Yesterday';
      } else {
        return '${days}d ago';
      }
    }

    int hours = difference.inHours;
    if (hours > 0) {
      return '${hours}h ago';
    }

    int minutes = difference.inMinutes;
    if (minutes > 0) {
      return '${hours}min ago';
    } else {
      return 'just now';
    }

    if (difference.inDays < 30) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '${months}mo ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '${years}y ago';
    }
  }
  String get formatReceivedTime {
    DateTime? dateTime = parseToDateTime;
    if(dateTime == null) return this;

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return DateFormat.jm().format(dateTime); // Today: show time -> e.g., 1:47 AM, 10:12 PM
    } else if (difference.inDays < 7 && now.weekday != dateTime.weekday) {
      return DateFormat.E().format(dateTime);  // Within the last 7 days, not today: show weekday name -> e.g., Mon, Fri
    } else if (difference.inDays < 365 && now.month != dateTime.month) {
      return DateFormat('MMM d').format(dateTime); // This month: // e.g., Jun 25, May 7
    } else {
      // Older: full format ->  e.g., 13-Jan-2024, 10-Dec-2023
      return DateFormat('d-MMM-yyyy').format(dateTime); //
    }
  }

  String toTitleCase() {
    if (length <= 1) return toUpperCase();
    return split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }
  int get calculateAge {
    DateTime?  dob = parseToDateTime;
    if(dob == null) return 0;
    final today = DateTime.now();
    int age = today.year - dob.year;

    if (today.month < dob.month || (today.month == dob.month && today.day < dob.day)) {
      age--;
    }

    return age<95 ? age : 95;
  }
  String get toYesNo => this == '1' ? 'Yes' : this == '0' ? 'No' : this ;
  int get fromYesNo => this == 'Yes' ? 1 : 0 ;
  bool get isYes => this == 'Yes';
}
