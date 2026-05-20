import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_practical_task/models/usermodel.dart';
import '../utils/app_theme.dart';

class UserDetailScreen extends StatelessWidget {
  final UserModel user;

  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        backgroundColor: AppTheme.secondary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded,
              color: AppTheme.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('User Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection('Contact Information', [
                    _buildInfoRow(Icons.email_outlined, 'Email', user.email),
                    _buildInfoRow(Icons.phone_outlined, 'Phone', user.phone),
                    _buildInfoRow(
                        Icons.language_rounded, 'Website', user.website),
                  ]),
                  const SizedBox(height: 16),
                  _buildSection('Address', [
                    _buildInfoRow(
                        Icons.location_on_outlined, 'Location',
                        user.address.fullAddress),
                    _buildInfoRow(Icons.location_city_outlined, 'City',
                        user.address.city),
                  ]),
                  const SizedBox(height: 16),
                  _buildSection('Company', [
                    _buildInfoRow(
                        Icons.business_outlined, 'Name', user.company.name),
                    _buildInfoRow(Icons.format_quote_outlined, 'Catchphrase',
                        user.company.catchPhrase),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    final colors = _getAvatarColors(user.id);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.secondary,
        border: const Border(
          bottom: BorderSide(color: Color(0xFF3A3A5C), width: 1),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Center(
              child: Text(
                user.initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user.name,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '@${user.username}',
            style: const TextStyle(
              color: AppTheme.highlight,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            user.company.name,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF3A3A5C), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Text(
              title,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 4),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Builder(
      builder: (context) => InkWell(
        onLongPress: () {
          Clipboard.setData(ClipboardData(text: value));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$label copied to clipboard'),
              backgroundColor: AppTheme.accent,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: AppTheme.highlight, size: 18),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _getAvatarColors(int id) {
    final colorSets = [
      [const Color(0xFFE94560), const Color(0xFFFF6B6B)],
      [const Color(0xFF0F3460), const Color(0xFF533483)],
      [const Color(0xFF2ECC71), const Color(0xFF27AE60)],
      [const Color(0xFF3498DB), const Color(0xFF2980B9)],
      [const Color(0xFFE67E22), const Color(0xFFF39C12)],
      [const Color(0xFF9B59B6), const Color(0xFF8E44AD)],
      [const Color(0xFF1ABC9C), const Color(0xFF16A085)],
      [const Color(0xFFE74C3C), const Color(0xFFC0392B)],
    ];
    return colorSets[id % colorSets.length];
  }
}
