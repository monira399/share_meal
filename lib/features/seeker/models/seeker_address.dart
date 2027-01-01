
class SeekerAddress {
  final String id;
  final String title;
  final String fullAddress;
  final String phone;
  final bool isDefault;

  const SeekerAddress({
    required this.id,
    required this.title,
    required this.fullAddress,
    required this.phone,
    this.isDefault = false,
  });

  SeekerAddress copyWith({
    String? title,
    String? fullAddress,
    String? phone,
    bool? isDefault,
  }) {
    return SeekerAddress(
      id: id,
      title: title ?? this.title,
      fullAddress: fullAddress ?? this.fullAddress,
      phone: phone ?? this.phone,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'fullAddress': fullAddress,
    'phone': phone,
    'isDefault': isDefault,
  };

  factory SeekerAddress.fromMap(Map<String, dynamic> map) {
    return SeekerAddress(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      fullAddress: map['fullAddress'] ?? '',
      phone: map['phone'] ?? '',
      isDefault: map['isDefault'] ?? false,
    );
  }
}
