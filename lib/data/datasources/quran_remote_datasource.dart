import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quran_app/core/constants/api_constants.dart';
import 'package:quran_app/data/models/ayah_model.dart';
import 'package:quran_app/data/models/surah_model.dart';
import 'package:quran_app/data/models/surah_audio_model.dart';

abstract class QuranRemoteDataSource {
  /// Calls GET /surah endpoint
  Future<List<SurahModel>> getAllSurahs();

  /// Calls GET /surah/{surahNumber}/{edition} endpoint
  Future<List<AyahModel>> getSurahAudio(int surahNumber, String edition);
}

class QuranRemoteDataSourceImpl implements QuranRemoteDataSource {
  final http.Client client;

  QuranRemoteDataSourceImpl({required this.client});

  @override
  Future<List<SurahModel>> getAllSurahs() async {
    try {
      final response = await client
          .get(
            Uri.parse('${ApiConstants.baseUrl}${ApiConstants.surahEndpoint}'),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonMap = json.decode(response.body);
        final List<dynamic> data = jsonMap['data'];
        return data.map((json) => SurahModel.fromJson(json)).toList();
      } else {
        throw ServerException(
          'Failed to load surahs from server (Status: ${response.statusCode})',
        );
      }
    } on http.ClientException {
      throw NetworkException('Network connection failure.');
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException('An unexpected error occurred: ${e.toString()}');
    }
  }

  @override
  Future<List<AyahModel>> getSurahAudio(int surahNumber, String edition) async {
    try {
      final response = await client
          .get(
            Uri.parse(
              '${ApiConstants.baseUrl}/surah/$surahNumber/editions/$edition,en.transliteration,id.indonesian',
            ),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonMap = json.decode(response.body);
        final surahAudio = SurahAudioModel.fromJson(jsonMap);
        return surahAudio.ayahs;
      } else {
        throw ServerException(
          'Failed to load surah audio from server (Status: ${response.statusCode})',
        );
      }
    } on http.ClientException {
      throw NetworkException('Network connection failure.');
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException('An unexpected error occurred: ${e.toString()}');
    }
  }
}

class ServerException implements Exception {
  final String message;
  ServerException(this.message);
  @override
  String toString() => message;
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
  @override
  String toString() => message;
}
