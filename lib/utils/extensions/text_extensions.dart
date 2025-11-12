
extension TextExtension on String {
  String get capitalizeFirstLetter => "${this[0].toUpperCase()}${substring(1).toLowerCase()}";

  String get getExtensionFromFilePath => split('.').last;

  String get getFileNameFromFilePath => split('/').last;
}
