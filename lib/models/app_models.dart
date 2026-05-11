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
      uid: json['uid'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'],
      aadhaar: json['aadhaar'],
      location: json['location'],
      profileImage: json['profileImage'],
      farmSize: json['farmSize'],
      primaryCrop: json['primaryCrop'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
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
      id: json['id'] ?? '',
      diseaseName: json['diseaseName'] ?? '',
      confidence: (json['confidence'] ?? 0).toDouble(),
      severity: json['severity'] ?? 'low',
      description: json['description'] ?? '',
      treatments: List<String>.from(json['treatments'] ?? []),
      imageUrl: json['imageUrl'],
      scannedAt: DateTime.parse(json['scannedAt'] ?? DateTime.now().toIso8601String()),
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
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: json['originalPrice']?.toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      imageUrl: json['imageUrl'],
      inStock: json['inStock'] ?? true,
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
      id: json['id'] ?? '',
      diseaseName: json['diseaseName'] ?? '',
      location: json['location'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      severity: json['severity'] ?? 'low',
      description: json['description'] ?? '',
      distanceKm: (json['distanceKm'] ?? 0).toDouble(),
      reportedAt: DateTime.parse(json['reportedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
