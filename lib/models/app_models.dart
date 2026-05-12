class UserModel {
  final String uid;
  final String name;
  final String phone;
  final String? email;
  final String? aadhaar;
  final String? location;
  final String? profileImage;
  final String? farmSize;
  final String? primaryCrop;
  final DateTime? createdAt;

  UserModel({
    required this.uid,
    required this.name,
    required this.phone,
    this.email,
    this.aadhaar,
    this.location,
    this.profileImage,
    this.farmSize,
    this.primaryCrop,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      email: json['email']?.toString(),
      aadhaar: json['aadhaar']?.toString(),
      location: json['location']?.toString(),
      profileImage: json['profileImage']?.toString(),
      farmSize: json['farmSize']?.toString(),
      primaryCrop: json['primaryCrop']?.toString(),
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'name': name,
    'phone': phone,
    'email': email,
    'aadhaar': aadhaar,
    'location': location,
    'profileImage': profileImage,
    'farmSize': farmSize,
    'primaryCrop': primaryCrop,
    'createdAt': createdAt?.toIso8601String(),
  };
}

class ScanResultModel {
  final String id;
  final String diseaseName;
  final double confidence;
  final String severity;
  final String description;
  final List<String> treatments;
  final String? imageUrl;
  final DateTime scannedAt;

  ScanResultModel({
    required this.id,
    required this.diseaseName,
    required this.confidence,
    required this.severity,
    required this.description,
    required this.treatments,
    this.imageUrl,
    required this.scannedAt,
  });

  factory ScanResultModel.fromJson(Map<String, dynamic> json) {
    return ScanResultModel(
      id: json['id']?.toString() ?? '',
      diseaseName: json['diseaseName']?.toString() ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      severity: json['severity']?.toString() ?? 'low',
      description: json['description']?.toString() ?? '',
      treatments: (json['treatments'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      imageUrl: json['imageUrl']?.toString(),
      scannedAt: DateTime.tryParse(json['scannedAt']?.toString() ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'diseaseName': diseaseName,
    'confidence': confidence,
    'severity': severity,
    'description': description,
    'treatments': treatments,
    'imageUrl': imageUrl,
    'scannedAt': scannedAt.toIso8601String(),
  };
}

class ProductModel {
  final String id;
  final String name;
  final String description;
  final String category;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviewCount;
  final String? imageUrl;
  final bool inStock;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    this.originalPrice,
    this.rating = 0,
    this.reviewCount = 0,
    this.imageUrl,
    this.inStock = true,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      imageUrl: json['imageUrl']?.toString(),
      inStock: json['inStock'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'category': category,
    'price': price,
    'originalPrice': originalPrice,
    'rating': rating,
    'reviewCount': reviewCount,
    'imageUrl': imageUrl,
    'inStock': inStock,
  };
}

class AlertModel {
  final String id;
  final String diseaseName;
  final String location;
  final double latitude;
  final double longitude;
  final String severity;
  final String description;
  final double distanceKm;
  final DateTime reportedAt;

  AlertModel({
    required this.id,
    required this.diseaseName,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.severity,
    required this.description,
    required this.distanceKm,
    required this.reportedAt,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id']?.toString() ?? '',
      diseaseName: json['diseaseName']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      severity: json['severity']?.toString() ?? 'low',
      description: json['description']?.toString() ?? '',
      distanceKm: (json['distanceKm'] as num?)?.toDouble() ?? 0.0,
      reportedAt: DateTime.tryParse(json['reportedAt']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}
