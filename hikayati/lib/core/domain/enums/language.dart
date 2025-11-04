
enum Language {
  english('English'),
  arabic('Arabic'),
  french('French');

  const Language(this.value);
  final String value;

  static Language fromString(String value) {
    return Language.values.firstWhere(
      (language) => language.value == value,
    );
  }
}