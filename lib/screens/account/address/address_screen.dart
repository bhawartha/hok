import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  List<AddressModel> addresses = [
    AddressModel(
      id: '1',
      name: 'Pranali Deshmukh',
      addressLine1: 'Flat 4B, Shivaji Nagar,',
      addressLine2: 'Pune, Maharashtra — 411005',
      phone: '+91 98765 43210',
      isDefault: true,
      label: 'Default',
      badgeColor: const Color(0xFF4CAF50),
    ),
    AddressModel(
      id: '2',
      name: 'Pranali Deshmukh',
      addressLine1: '3rd Floor, Tech Park, Hinjewadi,',
      addressLine2: 'Pune, Maharashtra — 411057',
      phone: '+91 98765 43210',
      isDefault: false,
      label: 'Office',
      badgeColor: const Color(0xFFFF9800),
    ),
    AddressModel(
      id: '3',
      name: 'Pranali Deshmukh',
      addressLine1: '12, Saraswati Colony, Nashik,',
      addressLine2: 'Maharashtra — 422001',
      phone: '+91 94234 11222',
      isDefault: false,
      label: "Parent's Home",
      badgeColor: const Color(0xFFFFC107),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'My Addresses',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                return _buildAddressCard(addresses[index], index);
              },
            ),
          ),
          _buildAddButton(),
        ],
      ),
    );
  }

  Widget _buildAddressCard(AddressModel address, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: address.isDefault ? kGold : Colors.grey.withOpacity(0.1),
          width: address.isDefault ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: address.badgeColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: address.badgeColor, width: 1),
              ),
              child: Text(
                address.label,
                style: TextStyle(
                  color: address.badgeColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              address.name,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              address.addressLine1,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            Text(
              address.addressLine2,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.phone, size: 14, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 6),
                Text(
                  address.phone,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => _editAddress(address, index),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                Row(
                  children: [
                    if (!address.isDefault)
                      GestureDetector(
                        onTap: () => _setAsDefault(index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: kGold.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: kGold, width: 1),
                          ),
                          child: const Text(
                            'Set as Default',
                            style: TextStyle(
                              color: kGold,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    if (!address.isDefault) const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => _deleteAddress(index),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: GestureDetector(
          onTap: _addNewAddress,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, color: Theme.of(context).colorScheme.onPrimary, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Add New Address',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _setAsDefault(int index) {
    setState(() {
      for (var address in addresses) {
        address.isDefault = false;
      }
      addresses[index].isDefault = true;
      addresses[index].label = 'Default';
      addresses[index].badgeColor = const Color(0xFF4CAF50);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Address set as default'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _deleteAddress(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Delete Address',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Are you sure you want to delete this address?',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                addresses.removeAt(index);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Address deleted'),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  void _editAddress(AddressModel address, int index) {
    _showAddressDialog(address: address, index: index);
  }

  void _addNewAddress() {
    _showAddressDialog();
  }

  void _showAddressDialog({AddressModel? address, int? index}) {
    final nameController = TextEditingController(text: address?.name ?? '');
    final line1Controller = TextEditingController(text: address?.addressLine1 ?? '');
    final line2Controller = TextEditingController(text: address?.addressLine2 ?? '');
    final phoneController = TextEditingController(text: address?.phone ?? '');
    final labelController = TextEditingController(text: address?.label ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          address == null ? 'Add New Address' : 'Edit Address',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTextField(nameController, 'Full Name', Icons.person_outline),
              const SizedBox(height: 12),
              _buildTextField(line1Controller, 'Address Line 1', Icons.location_on_outlined),
              const SizedBox(height: 12),
              _buildTextField(line2Controller, 'Address Line 2', Icons.location_on_outlined),
              const SizedBox(height: 12),
              _buildTextField(phoneController, 'Phone Number', Icons.phone_outlined),
              const SizedBox(height: 12),
              _buildTextField(labelController, 'Label (e.g., Home, Office)', Icons.label_outline),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isEmpty ||
                  line1Controller.text.isEmpty ||
                  line2Controller.text.isEmpty ||
                  phoneController.text.isEmpty ||
                  labelController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Please fill all fields'),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                );
                return;
              }

              setState(() {
                if (address == null) {
                  addresses.add(
                    AddressModel(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: nameController.text,
                      addressLine1: line1Controller.text,
                      addressLine2: line2Controller.text,
                      phone: phoneController.text,
                      label: labelController.text,
                      isDefault: addresses.isEmpty,
                      badgeColor: _getBadgeColor(labelController.text),
                    ),
                  );
                } else {
                  addresses[index!] = AddressModel(
                    id: address.id,
                    name: nameController.text,
                    addressLine1: line1Controller.text,
                    addressLine2: line2Controller.text,
                    phone: phoneController.text,
                    label: labelController.text,
                    isDefault: address.isDefault,
                    badgeColor: _getBadgeColor(labelController.text),
                  );
                }
              });

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(address == null ? 'Address added' : 'Address updated'),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              );
            },
            child: Text(
              'Save',
              style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        prefixIcon: Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kGold, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
    );
  }

  Color _getBadgeColor(String label) {
    final lower = label.toLowerCase();
    if (lower.contains('default')) return const Color(0xFF4CAF50);
    if (lower.contains('office') || lower.contains('work')) return const Color(0xFFFF9800);
    if (lower.contains('home') || lower.contains('parent')) return const Color(0xFFFFC107);
    return kGold;
  }
}

class AddressModel {
  final String id;
  final String name;
  final String addressLine1;
  final String addressLine2;
  final String phone;
  String label;
  bool isDefault;
  Color badgeColor;

  AddressModel({
    required this.id,
    required this.name,
    required this.addressLine1,
    required this.addressLine2,
    required this.phone,
    required this.label,
    this.isDefault = false,
    this.badgeColor = const Color(0xFF4CAF50),
  });
}
