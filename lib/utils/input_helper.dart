import 'dart:io';

String readNonEmptyString(String prompt) {
  String? input;
  while (true) {
    stdout.write(prompt);
    input = stdin.readLineSync();
    if (input != null && input.isNotEmpty) {
      return input;
    }
    print('Input cannot be empty. Please try again.');
  }
}

int readInteger(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    if (input != null && input.isNotEmpty) {
      int? value = int.tryParse(input);
      if (value != null) {
        return value;
      }
    }
    print('Invalid input. Please enter a valid number.');
  }
}

String readOptionalString(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();
  return input ?? '';
}
