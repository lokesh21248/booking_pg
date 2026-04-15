import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/supabase_config.dart';
import '../models/property_model.dart';

class PropertyService {
  final SupabaseClient _supabase = SupabaseConfig.supabase;

  static const String _TABLE = 'public_properties';
  static const int DEFAULT_LIMIT = 20;

  /// Get properties with pagination
  Future<List<Property>> getProperties({
    int page = 1,
    int limit = DEFAULT_LIMIT,
  }) async {
    try {
      final offset = (page - 1) * limit;

      final response = await _supabase
          .from(_TABLE)
          .select()
          .range(offset, offset + limit - 1);

      if (response.isEmpty) return [];

      return (response as List)
          .map((json) => Property.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get properties: $e');
    }
  }

  /// Search properties with filters
  Future<List<Property>> searchProperties({
    String? city,
    String? type,
    double minPrice = 0,
    double maxPrice = 999999,
    String? searchQuery,
    int limit = DEFAULT_LIMIT,
    int offset = 0,
  }) async {
    try {
      final response = await _supabase.rpc(
        'search_properties',
        params: {
          'p_city': city,
          'p_type': type,
          'p_min_price': minPrice,
          'p_max_price': maxPrice,
          'p_search_query': searchQuery,
          'p_limit': limit,
          'p_offset': offset,
        },
      );

      if (response == null || (response as List).isEmpty) return [];

      return (response as List)
          .map((json) => Property.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to search properties: $e');
    }
  }

  /// Get property detail by ID
  Future<Property?> getPropertyDetail(String propertyId) async {
    try {
      final response = await _supabase.rpc(
        'get_property_detail',
        params: {'p_property_id': propertyId},
      );

      if (response == null) return null;

      return Property.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to get property detail: $e');
    }
  }

  /// Get properties by city
  Future<List<Property>> getPropertiesByCity(String city) async {
    try {
      final response = await _supabase
          .from(_TABLE)
          .select()
          .ilike('city', '%$city%')
          .limit(DEFAULT_LIMIT);

      if (response.isEmpty) return [];

      return (response as List)
          .map((json) => Property.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get properties by city: $e');
    }
  }

  /// Get properties by type
  Future<List<Property>> getPropertiesByType(String type) async {
    try {
      final response = await _supabase
          .from(_TABLE)
          .select()
          .eq('type', type)
          .limit(DEFAULT_LIMIT);

      if (response.isEmpty) return [];

      return (response as List)
          .map((json) => Property.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get properties by type: $e');
    }
  }

  /// Get all unique cities
  Future<List<String>> getCities() async {
    try {
      final response = await _supabase
          .from(_TABLE)
          .select('city')
          .distinct();

      if (response.isEmpty) return [];

      final cities = <String>{};
      for (var item in response as List) {
        final city = item['city'] as String?;
        if (city != null && city.isNotEmpty) {
          cities.add(city);
        }
      }
      return cities.toList()..sort();
    } catch (e) {
      throw Exception('Failed to get cities: $e');
    }
  }

  /// Get all unique property types
  Future<List<String>> getPropertyTypes() async {
    try {
      final response = await _supabase
          .from(_TABLE)
          .select('type')
          .distinct();

      if (response.isEmpty) return [];

      final types = <String>{};
      for (var item in response as List) {
        final type = item['type'] as String?;
        if (type != null && type.isNotEmpty) {
          types.add(type);
        }
      }
      return types.toList()..sort();
    } catch (e) {
      throw Exception('Failed to get property types: $e');
    }
  }

  /// Get price range
  Future<Map<String, double>> getPriceRange() async {
    try {
      final response = await _supabase
          .from(_TABLE)
          .select('price_night')
          .order('price_night', ascending: true);

      if (response.isEmpty) {
        return {'min': 0, 'max': 0};
      }

      double minPrice = double.infinity;
      double maxPrice = 0;

      for (var item in response as List) {
        final price = double.tryParse(item['price_night'].toString()) ?? 0;
        if (price < minPrice) minPrice = price;
        if (price > maxPrice) maxPrice = price;
      }

      return {
        'min': minPrice == double.infinity ? 0 : minPrice,
        'max': maxPrice,
      };
    } catch (e) {
      throw Exception('Failed to get price range: $e');
    }
  }
}
