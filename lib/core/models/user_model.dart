class User {
  final String id;
  final String name;
  final String phoneNumber;
  final String? profileImage;
  final String? email;
  final String riderId;
  final bool isProfileComplete;
  final DateTime joinDate;
  final double walletBalance;
  final bool isOnline;

  const User({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.profileImage,
    this.email,
    required this.riderId,
    required this.isProfileComplete,
    required this.joinDate,
    required this.walletBalance,
    required this.isOnline,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      profileImage: json['profileImage'] as String?,
      email: json['email'] as String?,
      riderId: json['riderId'] as String,
      isProfileComplete: json['isProfileComplete'] as bool,
      joinDate: DateTime.parse(json['joinDate'] as String),
      walletBalance: (json['walletBalance'] as num).toDouble(),
      isOnline: json['isOnline'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'email': email,
      'riderId': riderId,
      'isProfileComplete': isProfileComplete,
      'joinDate': joinDate.toIso8601String(),
      'walletBalance': walletBalance,
      'isOnline': isOnline,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? phoneNumber,
    String? profileImage,
    String? email,
    String? riderId,
    bool? isProfileComplete,
    DateTime? joinDate,
    double? walletBalance,
    bool? isOnline,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      email: email ?? this.email,
      riderId: riderId ?? this.riderId,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      joinDate: joinDate ?? this.joinDate,
      walletBalance: walletBalance ?? this.walletBalance,
      isOnline: isOnline ?? this.isOnline,
    );
  }
} 