import 'package:flutter/material.dart';
import '../../utils/constants/colors.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  void _handleTap(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Tapped on $title')));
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
          'Help & Support',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_box, color: Color(0xFF4CAF50)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Our team is available Mon-Sat, 9AM to 7PM IST',
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'GET HELP'),
            _buildCardGroup(context, [
              _buildListItem(
                context,
                title: 'Live Chat',
                icon: Icons.chat_bubble_outline,
                iconBgColor: Colors.green.withOpacity(0.1),
                iconColor: Colors.green,
                trailingWidget: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Online',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              _buildListItem(
                context,
                title: 'Call Us',
                icon: Icons.call,
                iconBgColor: Colors.blue.withOpacity(0.1),
                iconColor: Colors.pinkAccent,
                trailingText: '+91 98000 00000',
              ),
              _buildListItem(
                context,
                title: 'Email Support',
                icon: Icons.mail_outline,
                iconBgColor: Colors.orange.withOpacity(0.1),
                iconColor: Colors.purple.shade200,
                trailingText: 'help@hok.in',
              ),
              _buildListItem(
                context,
                title: 'WhatsApp Us',
                icon: Icons.camera_alt_outlined,
                iconBgColor: Colors.purple.withOpacity(0.1),
                iconColor: Colors.grey.shade700,
              ),
            ]),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'FAQS'),
            _buildCardGroup(context, [
              _buildListItem(
                context,
                title: 'Shipping & Delivery',
                icon: Icons.help_outline,
                iconBgColor: Colors.grey.withOpacity(0.1),
                iconColor: Colors.pinkAccent,
              ),
              _buildListItem(
                context,
                title: 'Saree Care Guide',
                icon: Icons.help_outline,
                iconBgColor: Colors.grey.withOpacity(0.1),
                iconColor: Colors.pinkAccent,
              ),
              _buildListItem(
                context,
                title: 'Size & Measurement Guide',
                icon: Icons.help_outline,
                iconBgColor: Colors.grey.withOpacity(0.1),
                iconColor: Colors.pinkAccent,
              ),
            ]),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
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

  Widget _buildCardGroup(BuildContext context, List<Widget> items) {
    return Container(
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
      child: Column(
        children: List.generate(items.length, (index) {
          return Column(
            children: [
              items[index],
              if (index < items.length - 1)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
                  indent: 16,
                  endIndent: 16,
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildListItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    String? trailingText,
    Widget? trailingWidget,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _handleTap(context, title),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              if (trailingText != null) ...[
                Text(
                  trailingText,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
                const SizedBox(width: 8),
              ],
              if (trailingWidget != null) ...[
                trailingWidget,
                const SizedBox(width: 8),
              ],
              Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
