class HadithBook {
  final String name;

  HadithBook({required this.name});

  factory HadithBook.fromJson(Map<String, dynamic> json) {
    return HadithBook(name: json['name'] ?? '');
  }
}

class HadithChapter {
  final String chapterEnglish;
  final String chapterArabic;

  HadithChapter({required this.chapterEnglish, required this.chapterArabic});

  factory HadithChapter.fromJson(Map<String, dynamic> json) {
    return HadithChapter(chapterEnglish: json['chapter_english'] ?? '', chapterArabic: json['chapter_arabic'] ?? '');
  }
}

class Hadith {
  final String arabic;
  final String english;
  final String? narrator;
  final String? book;
  final String? chapterNumber;
  final String? hadithNumber;

  Hadith({
    required this.arabic,
    required this.english,
    this.narrator,
    this.book,
    this.chapterNumber,
    this.hadithNumber,
  });

  factory Hadith.fromJson(Map<String, dynamic> json) {
    return Hadith(
      // Backend returns 'hadith_arabic' for Arabic text
      arabic: json['hadith_arabic'] ?? json['arabic'] ?? json['arabic_text'] ?? '',
      // Backend returns 'hadith_english' for English text
      english: json['hadith_english'] ?? json['english'] ?? json['english_text'] ?? '',
      // Backend returns 'english_chapter' as chapter name, not narrator
      narrator: json['english_chapter'] ?? json['narrator'] ?? '',
      // Backend returns 'reference' for book name
      book: json['reference'] ?? json['book_name'] ?? '',
      chapterNumber: json['chapter_no']?.toString(),
      // Backend returns 'hadith_number' as string like "Hadith 33"
      hadithNumber: json['hadith_number']?.toString() ?? json['hadith_no']?.toString(),
    );
  }
}
