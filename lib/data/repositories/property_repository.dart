import '../../models/property_model.dart';
import '../services/supabase_service.dart';

class PropertyRepository {
  final Map<String, PropertyModel> _cache = {};

  Future<List<PropertyModel>> getProperties({
    int page = 1,
    double? minPrice,
    double? maxPrice,
  }) async {
    final data = await SupabaseService.getProperties(
      page: page,
      minPrice: minPrice,
      maxPrice: maxPrice,
    );
    return data.map(PropertyModel.fromJson).toList();
  }

  Future<PropertyModel> getPropertyById(String id) async {
    if (_cache.containsKey(id)) return _cache[id]!;
    final data = await SupabaseService.getPropertyById(id);
    final model = PropertyModel.fromJson(data);
    _cache[id] = model;
    return model;
  }

  void clearCache() => _cache.clear();
}
