import 'package:quran_app/domain/entities/surah_entity.dart';
import 'package:quran_app/domain/repositories/quran_repository.dart';

class GetAllSurahsUseCase {
  final QuranRepository repository;

  GetAllSurahsUseCase(this.repository);

  Future<List<SurahEntity>> call() async {
    return await repository.getAllSurahs();
  }
}
