class Flag {
  final String country;
  final String imagePath;

  const Flag({
    required this.country,
    required this.imagePath,
  });
}

const List<Flag> flags = [
  Flag(country: 'Япония', imagePath: 'assets/images/jp.png'),
  Flag(country: 'Бразилия', imagePath: 'assets/images/br.png'),
  Flag(country: 'Канада', imagePath: 'assets/images/ca.png'),
  
];