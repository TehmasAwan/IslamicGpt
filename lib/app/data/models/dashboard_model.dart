import 'package:islamicgpt/app/data/models/quran_model.dart';
import 'package:islamicgpt/app/data/models/hadith_model.dart';

class DashboardData {
  final Ayah randomAyah;
  final Hadith randomHadith;

  DashboardData({required this.randomAyah, required this.randomHadith});

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      randomAyah: Ayah.fromJson(json['quran'] ?? {}),
      randomHadith: Hadith.fromJson(json['hadith'] ?? {}),
    );
  }
}
