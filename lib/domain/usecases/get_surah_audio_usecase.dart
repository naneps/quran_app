import 'package:quran_app/core/constants/api_constants.dart';
import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/repositories/quran_repository.dart';

class GetSurahAudioUseCase {
  final QuranRepository repository;

  GetSurahAudioUseCase(this.repository);

  Future<List<AyahEntity>> call(int surahNumber, {String? edition}) async {
    return await repository.getSurahAudio(
      surahNumber,
      edition ?? ApiConstants.defaultEdition,
    );
  }
}
