class CategoryHelper {
  static const List<String> categories = [
    'Wall Lamps',
    'Ceiling Lamps',
    'Droplights',
    'Chandeliers',
  ];

  static const Map<String, String> categoryPrefix = {
    'Wall Lamps': 'WL',
    'Ceiling Lamps': 'CL',
    'Droplights': 'DL',
    'Chandeliers': 'CH',
  };

  static String getCategoryPrefix(String category) {
    return categoryPrefix[category] ?? 'PR';
  }

  static String generateItemNumber(String category, int count) {
    final prefix = getCategoryPrefix(category);
    final number = (count + 1).toString().padLeft(3, '0');
    return '$prefix-$number';
  }
}
