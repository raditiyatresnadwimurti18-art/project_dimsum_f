import '../models/dimsum_model.dart';
import '../services/dimsum_api_service.dart';

/// Repository class that manages dimsum data flow.
class DimsumRepository {
  final DimsumApiService _apiService;

  DimsumRepository({DimsumApiService? apiService})
      : _apiService = apiService ?? DimsumApiService();

  /// Fetches and maps raw API response to a list of [DimsumModel].
  Future<List<DimsumModel>> getAllDimsum() async {
    try {
      final rawList = await _apiService.fetchDimsumRaw();
      return rawList.map((json) => DimsumModel.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
