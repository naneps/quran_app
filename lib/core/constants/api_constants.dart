class ApiConstants {
  static const String baseUrl = 'https://api.alquran.cloud/v1';
  static const String defaultEdition = 'ar.alafasy';

  // API endpoints
  static const String surahEndpoint = '/surah';

  // Available reciters/editions for optional selection
  static const List<Map<String, String>> reciters = [
    {
      'id': 'ar.alafasy',
      'name': 'Mishary Alafasy',
      'englishName': 'Mishary Alafasy',
    },
    {
      'id': 'ar.abdurrahmaansudais',
      'name': 'Abdurrahmaan As-Sudais',
      'englishName': 'Abdurrahmaan As-Sudais',
    },
    {
      'id': 'ar.minshawi',
      'name': 'Mohamed Siddiq al-Minshawi',
      'englishName': 'Mohamed Siddiq al-Minshawi',
    },
    {
      'id': 'ar.husary',
      'name': 'Mahmoud Khalil Al-Husary',
      'englishName': 'Mahmoud Khalil Al-Husary',
    },
    {
      'id': 'ar.mahermuaiqly',
      'name': 'Maher Al Muaiqly',
      'englishName': 'Maher Al Muaiqly',
    },
  ];
}
