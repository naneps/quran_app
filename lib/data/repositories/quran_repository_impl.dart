import 'package:quran_app/core/errors/failures.dart';
import 'package:quran_app/data/datasources/quran_remote_datasource.dart';
import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';
import 'package:quran_app/domain/repositories/quran_repository.dart';

class QuranRepositoryImpl implements QuranRepository {
  final QuranRemoteDataSource remoteDataSource;

  QuranRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SurahEntity>> getAllSurahs() async {
    try {
      return await remoteDataSource.getAllSurahs();
    } on NetworkException catch (e) {
      throw NetworkFailure(e.message);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<AyahEntity>> getSurahAudio(
    int surahNumber,
    String edition,
  ) async {
    try {
      return await remoteDataSource.getSurahAudio(surahNumber, edition);
    } on NetworkException catch (e) {
      throw NetworkFailure(e.message);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
