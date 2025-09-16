class DeliveryBoy {
  final String id;
  final String name;
  final String phone;
  final String? email;
  final String? photoUrl;
  final String vehicleType;
  final String? vehicleNumber;
  final String status; 
  final List<String> assignedOrders;
  final double? latitude;
  final double? longitude;

  DeliveryBoy({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    this.photoUrl,
    required this.vehicleType,
    this.vehicleNumber,
    required this.status,
    this.assignedOrders = const [],
    this.latitude,
    this.longitude,
  });

  factory DeliveryBoy.fromMap(Map<String, dynamic> map, String documentId) {
    return DeliveryBoy(
      id: documentId,
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'],
      photoUrl: map['photoUrl'],
      vehicleType: map['vehicleType'] ?? '',
      vehicleNumber: map['vehicleNumber'],
      status: map['status'] ?? 'offline',
      assignedOrders: List<String>.from(map['assignedOrders'] ?? []),
      latitude: (map['currentLocation']?['latitude']),
      longitude: (map['currentLocation']?['longitude']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'photoUrl': photoUrl,
      'vehicleType': vehicleType,
      'vehicleNumber': vehicleNumber,
      'status': status,
      'assignedOrders': assignedOrders,
      'currentLocation': {
        'latitude': latitude,
        'longitude': longitude,
      },
    };
  }
}
