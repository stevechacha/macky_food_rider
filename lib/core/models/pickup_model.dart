enum PickupStatus {
  pending,
  inProgress,
  completed,
  declined,
}

enum RouteStatus {
  draft,
  reviewing,
  approved,
  rejected,
}

class Pickup {
  final String id;
  final String restaurantName;
  final String restaurantImage;
  final String address;
  final double amount;
  final PickupStatus status;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? notes;

  const Pickup({
    required this.id,
    required this.restaurantName,
    required this.restaurantImage,
    required this.address,
    required this.amount,
    required this.status,
    required this.createdAt,
    this.completedAt,
    this.notes,
  });

  factory Pickup.fromJson(Map<String, dynamic> json) {
    return Pickup(
      id: json['id'] as String,
      restaurantName: json['restaurantName'] as String,
      restaurantImage: json['restaurantImage'] as String,
      address: json['address'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: PickupStatus.values.firstWhere(
        (e) => e.toString() == 'PickupStatus.${json['status']}',
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantName': restaurantName,
      'restaurantImage': restaurantImage,
      'address': address,
      'amount': amount,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'notes': notes,
    };
  }

  Pickup copyWith({
    String? id,
    String? restaurantName,
    String? restaurantImage,
    String? address,
    double? amount,
    PickupStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
    String? notes,
  }) {
    return Pickup(
      id: id ?? this.id,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantImage: restaurantImage ?? this.restaurantImage,
      address: address ?? this.address,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
    );
  }
}

class Route {
  final String id;
  final String name;
  final String address;
  final double amount;
  final RouteStatus status;
  final DateTime createdAt;
  final DateTime? approvedAt;
  final String? notes;

  const Route({
    required this.id,
    required this.name,
    required this.address,
    required this.amount,
    required this.status,
    required this.createdAt,
    this.approvedAt,
    this.notes,
  });

  factory Route.fromJson(Map<String, dynamic> json) {
    return Route(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: RouteStatus.values.firstWhere(
        (e) => e.toString() == 'RouteStatus.${json['status']}',
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      approvedAt: json['approvedAt'] != null
          ? DateTime.parse(json['approvedAt'] as String)
          : null,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'amount': amount,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'approvedAt': approvedAt?.toIso8601String(),
      'notes': notes,
    };
  }

  Route copyWith({
    String? id,
    String? name,
    String? address,
    double? amount,
    RouteStatus? status,
    DateTime? createdAt,
    DateTime? approvedAt,
    String? notes,
  }) {
    return Route(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      approvedAt: approvedAt ?? this.approvedAt,
      notes: notes ?? this.notes,
    );
  }
} 