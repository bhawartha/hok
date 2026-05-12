import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';

class PaymentMethod {
  final String id;
  final Widget logo;
  final String title;
  final String subtitle;
  final String? badgeText;
  final Color? badgeColor;
  final Color? badgeTextColor;

  PaymentMethod({
    required this.id,
    required this.logo,
    required this.title,
    required this.subtitle,
    this.badgeText,
    this.badgeColor,
    this.badgeTextColor,
  });
}

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  List<PaymentMethod> savedCards = [];
  List<PaymentMethod> upiAccounts = [];
  List<PaymentMethod> netBanking = [];

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    savedCards = [
      PaymentMethod(
        id: '1',
        logo: _buildLogo('VISA', const Color(0xFF1434CB)),
        title: '**** **** **** 4242',
        subtitle: 'Expires 08/27 • HDFC Bank',
        badgeText: 'Default',
        badgeColor: const Color(0xFFE8F5E9),
        badgeTextColor: const Color(0xFF2E7D32),
      ),
      PaymentMethod(
        id: '2',
        logo: _buildLogo('MC', const Color(0xFFEB001B)),
        title: '**** **** **** 8171',
        subtitle: 'Expires 03/26 • SBI Bank',
      ),
    ];

    upiAccounts = [
      PaymentMethod(
        id: '3',
        logo: _buildLogo('GPay', const Color(0xFF1EA362)),
        title: 'pranali@okaxis',
        subtitle: 'Google Pay',
        badgeText: 'Active',
        badgeColor: const Color(0xFFFFF8E1),
        badgeTextColor: const Color(0xFFF57F17),
      ),
      PaymentMethod(
        id: '4',
        logo: _buildLogo('PhPe', const Color(0xFF5E35B1)),
        title: '9876543210@ybl',
        subtitle: 'PhonePe',
      ),
    ];

    netBanking = [
      PaymentMethod(
        id: '5',
        logo: Container(
          width: 48,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Icon(Icons.account_balance, color: Colors.grey, size: 20),
        ),
        title: 'HDFC Bank',
        subtitle: 'Savings Account',
      ),
    ];
  }

  static Widget _buildLogo(String text, Color color) {
    return Container(
      width: 48,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  void _removeItem(List<PaymentMethod> list, String id) {
    setState(() {
      list.removeWhere((item) => item.id == id);
    });
  }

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
          'Payment Methods',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 1,
                    width: 20,
                    color: kGold.withOpacity(0.5),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Icon(Icons.diamond, size: 8, color: kGold),
                  ),
                  Container(
                    height: 1,
                    width: 20,
                    color: kGold.withOpacity(0.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (savedCards.isNotEmpty) ...[
              _buildSectionTitle('SAVED CARDS'),
              ...savedCards.map((card) => _buildPaymentItem(card, () => _removeItem(savedCards, card.id))),
              const SizedBox(height: 16),
            ],
            if (upiAccounts.isNotEmpty) ...[
              _buildSectionTitle('UPI ACCOUNTS'),
              ...upiAccounts.map((account) => _buildPaymentItem(account, () => _removeItem(upiAccounts, account.id))),
              const SizedBox(height: 16),
            ],
            if (netBanking.isNotEmpty) ...[
              _buildSectionTitle('NET BANKING'),
              ...netBanking.map((bank) => _buildPaymentItem(bank, () => _removeItem(netBanking, bank.id))),
              const SizedBox(height: 24),
            ],
            InkWell(
              onTap: () {},
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.3), width: 1.5),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Add Payment Method',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildPaymentItem(PaymentMethod item, VoidCallback onDelete) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          item.logo,
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
          ),
          if (item.badgeText != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: item.badgeColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                item.badgeText!,
                style: TextStyle(
                  color: item.badgeTextColor,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          InkWell(
            onTap: onDelete,
            child: Icon(
              Icons.delete_outline,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
