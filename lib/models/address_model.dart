class AddressModel {
  final String name;
  final String fullAddress;
  final String phone;
  final String label; // Home, Office, etc.
  final bool isDefault;

  const AddressModel({
    required this.name,
    required this.fullAddress,
    required this.phone,
    required this.label,
    this.isDefault = false,
  });
}
