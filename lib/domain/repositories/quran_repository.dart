import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';

abstract class QuranRepository {
  /// Fetches a list of all 114 Surahs
  Future<List<SurahEntity>> getAllSurahs();

  /// Fetches the list of Ayahs with audio URLs for a given Surah number and reciter edition
  Future<List<AyahEntity>> getSurahAudio(int surahNumber, String edition);
}
