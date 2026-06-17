class Surah {
  final int number;
  final String name;
  final String englishName;
  final String englishNameTranslation;
  final int numberOfAyahs;
  final String revelationType;

  Surah({
    required this.number,
    required this.name,
    required this.englishName,
    required this.englishNameTranslation,
    required this.numberOfAyahs,
    required this.revelationType,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'] ?? 0,
      name: json['name'] ?? '',
      englishName: json['englishName'] ?? '',
      englishNameTranslation: json['englishNameTranslation'] ?? '',
      numberOfAyahs: json['numberOfAyahs'] ?? 0,
      revelationType: json['revelationType'] ?? '',
    );
  }
}

class Ayah {
  final int surahNumber;
  final int ayahNumber;
  final String arabicText;
  final String englishTranslation;
  final String? frenchTranslation;
  final String? arabicTafsir;

  Ayah({
    required this.surahNumber,
    required this.ayahNumber,
    required this.arabicText,
    required this.englishTranslation,
    this.frenchTranslation,
    this.arabicTafsir,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      surahNumber: json['surah_num'] ?? 0,
      ayahNumber: json['ayah_num'] ?? 0,
      // Backend returns 'Surah' as Arabic text, 'english_translation' as English
      arabicText: json['Surah'] ?? json['arabic_text'] ?? '',
      englishTranslation: json['english_translation'] ?? '',
      frenchTranslation: json['french_translation'],
      // Arabic tafsir is returned as 'arabic_translation' from backend
      arabicTafsir: json['arabic_translation'],
    );
  }
}
