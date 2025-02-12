import 'package:intl/intl.dart';

class Globals {

  static String packageName = "com.sql.manager.app";
  static String enviroment = "DEVELOPMENT";//PRODUCTION_STAGE, DEVELOPMENT, PRODUCTION
  static String webProtocol = 'https:';
  static String getFormattedDate(var date, {bool dateOnly = false}) {
    var day = date != null && date != ""
        ? int.parse(date.substring(
        date.lastIndexOf('-') + 1, date.lastIndexOf('-') + 3))
        : 0;
    if(dateOnly) {
      if (!((day > 10) && (day < 19)))
        switch (day % 10) {
          case 1:
            return new DateFormat("dd'st' MMM,yyyy")
                .format(DateTime.parse('$date'));

          case 2:
            return new DateFormat("dd'nd' MMM,yyyy")
                .format(DateTime.parse('$date'));

          case 3:
            return new DateFormat("dd'rd' MMM,yyyy")
                .format(DateTime.parse('$date'));

          default:
            return new DateFormat("dd'th' MMM,yyyy")
                .format(DateTime.parse('$date'));
        }
      return new DateFormat("dd'th' MMM,yyyy")
          .format(DateTime.parse('$date'));
    }else {
      if (!((day > 10) && (day < 19)))
        switch (day % 10) {
          case 1:
            return new DateFormat("dd'st' MMM,yyyy hh:mm a")
                .format(DateTime.parse('$date'));

          case 2:
            return new DateFormat("dd'nd' MMM,yyyy hh:mm a")
                .format(DateTime.parse('$date'));

          case 3:
            return new DateFormat("dd'rd' MMM,yyyy hh:mm a")
                .format(DateTime.parse('$date'));

          default:
            return new DateFormat("dd'th' MMM,yyyy hh:mm a")
                .format(DateTime.parse('$date'));
        }
      return new DateFormat("dd'th' MMM,yyyy hh:mm a")
          .format(DateTime.parse('$date'));
    }
  }

  static DateFormat dateFormatter = DateFormat('yyyy-MM-dd');

  static DateFormat formattedDateMM = DateFormat("EE dd MMM, yyyy");
  static DateFormat formattedDateWithoutMonth = DateFormat("dd MMM, yyyy");

  }
List<String> basketTblNmChain = ['pos_basket', 'pos_basketproduct', 'pos_basketproductline', 'pos_basketcomponent', 'pos_basketpayment', 'pos_baskettable', 'pos_basket_allergy', 'pos_baskettax'];
