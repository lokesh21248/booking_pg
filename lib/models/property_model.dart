// ─── Property Model ───────────────────────────────────────────────────────────
class PropertyModel {
  final String id;
  final String ownerId;
  final String name;
  final String description;
  final double pricePerNight;
  final String address;
  final List<String> amenities;
  final int maxGuests;
  final int bedrooms;
  final int bathrooms;
  final bool isPublished;
  final double? latitude;
  final double? longitude;
  final List<String> images;
  final String? ownerName;
  final String? ownerAvatar;
  final double rating;
  final int reviewCount;
  final double? distance; // Added for UI design
  final DateTime createdAt;

  const PropertyModel({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.description,
    required this.pricePerNight,
    required this.address,
    required this.amenities,
    required this.maxGuests,
    required this.bedrooms,
    required this.bathrooms,
    required this.isPublished,
    this.latitude,
    this.longitude,
    this.images = const [],
    this.ownerName,
    this.ownerAvatar,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.distance,
    required this.createdAt,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    final images = json['property_images'] as List<dynamic>? ?? [];
    final profile = json['profiles'] as Map<String, dynamic>?;

    return PropertyModel(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      pricePerNight: (json['price_per_night'] as num).toDouble(),
      address: json['address'] as String? ?? '',
      amenities: List<String>.from(json['amenities'] as List? ?? []),
      maxGuests: json['max_guests'] as int? ?? 2,
      bedrooms: json['bedrooms'] as int? ?? 1,
      bathrooms: json['bathrooms'] as int? ?? 1,
      isPublished: json['is_published'] as bool? ?? false,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      images: images.map((e) => e['image_url'] as String).toList(),
      ownerName: profile?['full_name'] as String?,
      ownerAvatar: profile?['avatar_url'] as String?,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['review_count'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'owner_id': ownerId,
    'name': name,
    'description': description,
    'price_per_night': pricePerNight,
    'address': address,
    'amenities': amenities,
    'max_guests': maxGuests,
    'bedrooms': bedrooms,
    'bathrooms': bathrooms,
    'is_published': isPublished,
  };

  String get thumbnail => images.isNotEmpty
      ? images.first
      : 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800';

  PropertyModel copyWith({
    String? name,
    String? description,
    double? pricePerNight,
    String? address,
    List<String>? amenities,
    bool? isPublished,
  }) {
    return PropertyModel(
      id: id, ownerId: ownerId,
      name: name ?? this.name,
      description: description ?? this.description,
      pricePerNight: pricePerNight ?? this.pricePerNight,
      address: address ?? this.address,
      amenities: amenities ?? this.amenities,
      maxGuests: maxGuests, bedrooms: bedrooms, bathrooms: bathrooms,
      isPublished: isPublished ?? this.isPublished,
      images: images, ownerName: ownerName, ownerAvatar: ownerAvatar,
      rating: rating, reviewCount: reviewCount, createdAt: createdAt,
    );
  }
}
