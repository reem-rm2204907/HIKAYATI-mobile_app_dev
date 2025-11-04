enum Level {
  kg1('KG1'),
  kg2('KG2'),
  year1('Year 1'),
  year2('Year 2'),
  year3('Year 3'),
  year4('Year 4'),
  year5('Year 5'),
  year6('Year 6');

  const Level(this.value);
  final String value;

  static Level fromString(String value) {
    return Level.values.firstWhere(
      (level) => level.value == value,
    );
  }

}
