part of 'extensions.dart';


///Nullable String
extension StringNExtension on String? {
  /// check valid string
  bool get isValid => (this ?? '').isValid;
}

// ignore: public_member_api_docs
extension StringExtension on String {
  ///Returns the given text by only making the first character in capital and rest in lowe case.
  String get upperCaseFirst {
    if (length > 1) {
      return '${this[0].toUpperCase()}${substring(1, length).toLowerCase()}';
    } else {
      return this;
    }
  }

  ///Puts the given String inside qutation
  String get quoted => '❝$this❞';

  ///Removes all the special characters from the given String
  String get filtered {
    return replaceAll(RegExp(r'[^\w\s]+'), '')
        .replaceAll(' ', '')
        .replaceAll('_', '')
        .replaceAll('*', '')
        .replaceAll('_', '')
        .replaceAll('-', '')
        .replaceAll('#', '')
        .replaceAll('\n', '')
        .replaceAll('!', '')
        .replaceAll('[', '')
        .replaceAll('(', '')
        .replaceAll(')', '')
        .replaceAll(']', '');
  }

  ///If the string is empty, then it will be returned null
  String? get nullable => ifValid();

  ///Returns a valid [String] which has characters length greater than [1] and not equal to ["null"]
  ///Otherwise [null] will be returned.
  ///Used on [UI] [Add] [Edit] page [Txtfield] values
  ///If minimum length is given, then any text which is less than [minLength] will be returned as [null]
  String? ifValid({int minLength = 1}) {
    final String _text = trim();
    bool isValid = _text.characters.isNotEmpty && _text != 'null';
    isValid = _text.length >= minLength;
    return isValid ? _text : null;
  }

  ///Returns only if the given input is a valid url.
  ///Note: you can pass a [Json] and it's [key] to parse the [value]
  ///or you can pass the [String] as direct input
  

  ///Parses int? from the given String
  int? get toInt => int.tryParse(this);

  ///If this String is not only empty space and contains some text
  ///to be considered as valid String
  bool get isValid => trim().isNotEmpty;

  ///Checks if this string is a valid Email
  // bool get isValidEmail => contains('@') && contains('.') && length > 5 ;
  bool get isValidEmail {
    final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+$',);
    return emailRegExp.hasMatch(trim());
  }
/*   bool get isValidEmail {
  final emailRegExp = RegExp(
    r'^[a-zA-Z0-9]+([.-][a-zA-Z0-9]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$',
  );
  return emailRegExp.hasMatch(trim());
} */



  ///This function converts the given String which is in camelCase
  String get camelCaseToString {
    // Use a regular expression to insert a space before each capital letter
    return replaceAllMapped(RegExp(r'([A-Z])'), (Match match) {
      return ' ${match.group(0)}';
    });
  }
  /// first letter of each word in a string to uppercase also insert a space before each capital letter
  String get titleCase => split(' ').map((word) => word.capitalize()).join(' ').
  replaceAllMapped(RegExp(r'([A-Z])'), (Match match) {
      return ' ${match.group(0)}';
    });

    /// second letter of each word in a string to uppercase also remove a space before each capital letter and do first letter small for example "Hello World" or "hello world" to "helloWorld"
    
  String get camelCase => split(' ').map((word) => word.capitalize()).join(' ').replaceAll(' ', '').replaceFirst(this[0], this[0].toLowerCase());
    
     String get enumCase {
     final normalizedInput = replaceAll('_', ' ');

    // Split the normalized input into words
    final words = normalizedInput.split(' ');

    // Process each word to transform it into camelCase
    final transformedWords = words.mapIndexed((index, word) {
      if (word.isEmpty) return '';
      if (index == 0) {
        // For the first word, make the first letter lowercase and keep the rest as lowercase
        return word[0].toLowerCase() + word.substring(1).toLowerCase();
      } else {
        // For subsequent words, capitalize the first letter
        return word[0].toUpperCase() + word.substring(1).toLowerCase();
      }
    }).toList();

    // Join the words without spaces to form camelCase
    return transformedWords.join('');
  }

    
  ///This will hide half of the email address with ***
  String get hideEmail {
    final List<String> splitEmail = split('@');
    if (splitEmail.isEmpty) {
      return this;
    }
    final String hiddenPart = splitEmail[0].substring(0, splitEmail[0].length ~/ 2);
    final String visiblePart = splitEmail[0].substring(splitEmail[0].length ~/ 2);
    final String hiddenEmail = '$hiddenPart${'*' * visiblePart.length}@${splitEmail[1]}';
    return hiddenEmail;
  }

  /// capitalizes the first letter of the string
  String get capitalizeFirstWord => '${this[0].toUpperCase()}${substring(1)}';


  /// write  extension for Flutter how set Text  camelcase, uppercase and lowercase
  String get capitalizeFirstLetter => '${this[0].toUpperCase()}${substring(1)}';
  

}
