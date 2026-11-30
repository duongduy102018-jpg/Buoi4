import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2563EB),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const ProfileScreen(),
    );
  }
}

/// Bảng màu lấy từ tên layer trong Figma
class AppColors {
  static const background = Color(0xFFF8FAFC);
  static const textPrimary = Color(0xFF0F172A);
  static const textSecondary = Color(0xFF64748B);
  static const textBody = Color(0xFF475569);
  static const pill = Color(0xFFF1F5F9);
  static const divider = Color(0xFFE2E8F0);
  static const verified = Color(0xFF0284C7);
}

/// Bóng đổ nhẹ dùng chung cho các thẻ trắng
const List<BoxShadow> kCardShadow = [
  BoxShadow(
    color: Color(0x0F0F172A),
    offset: Offset(0, 8),
    blurRadius: 18,
  ),
];

/// Viền 1px vẽ phía trên (foregroundDecoration) để KHÔNG làm tăng kích thước
BoxDecoration outlineDecoration(double radius) => BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.divider),
    );

/// Kiểu chữ tiêu đề mục: 17px Bold, cao 21px (khớp "81 Hug × 21 Hug")
const TextStyle kSectionTitle = TextStyle(
  fontSize: 17,
  height: 21 / 17,
  fontWeight: FontWeight.bold,
  color: AppColors.textPrimary,
);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        // Figma: Flutter Screen 390px — nội dung 342px (lề 24px mỗi bên)
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 390),
          child: const SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(24, 48, 24, 38),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TopBar(), //            342 × 48
                SizedBox(height: 24),
                ProfileHeader(), //     342 × 241
                SizedBox(height: 24),
                StatsCard(), //         342 × 72
                SizedBox(height: 24),
                AboutMe(), //           342 × 113
                SizedBox(height: 24),
                SkillsSection(), //     342 × 105
                SizedBox(height: 24),
                FeaturedProjects(), //  342 × 185
                SizedBox(height: 24),
                ContactCard(), //       342 × 192
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── 1. TopBar (342 × 48) ─────────────────────────
class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SquareIconButton(icon: Icons.arrow_back_ios_new, iconSize: 18, onTap: () {}),
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SquareIconButton(icon: Icons.share, iconSize: 20, onTap: () {}),
        ],
      ),
    );
  }
}

/// IconButton 48 × 48: nền trắng, bo góc 12, viền mảnh
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.iconSize = 20,
  });

  final IconData icon;
  final double iconSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          foregroundDecoration: outlineDecoration(12),
          child: Icon(icon, size: iconSize, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}

// ───────────────────────── 2. Profile Header (342 × 241) ─────────────────────────
// 140 (avatar) + 12 + 29 (tên) + 4 + 18 (chức danh) + 12 + 26 (ô vị trí) = 241
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Avatar — 140 × 140 / Verified
        SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Neutral ring — 3px
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.divider, width: 3),
                ),
              ),
              // Portrait — 128 × 128
              ClipOval(
                child: Image.asset(
                  'assets/images/avatar.png',
                  width: 128,
                  height: 128,
                  fit: BoxFit.cover,
                ),
              ),
              // Verified badge — 32 × 32
              Positioned(
                right: 4,
                bottom: 4,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.verified,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Icon(Icons.check, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Alex Rivers',
          style: TextStyle(
            fontSize: 24,
            height: 29 / 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Lead Mobile Engineer',
          style: TextStyle(
            fontSize: 15,
            height: 18 / 15,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 12),
        // Location Pill: cao 26 | Radius 20 | #F1F5F9
        Container(
          height: 26,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.pill,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, size: 14, color: AppColors.textBody),
              SizedBox(width: 4),
              Text(
                'Tokyo, Japan',
                style: TextStyle(
                  fontSize: 13,
                  height: 16 / 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBody,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ───────────────────────── 3. Stats Card (342 × 72) ─────────────────────────
class StatsCard extends StatelessWidget {
  const StatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kCardShadow,
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: _StatItem(value: '148', label: 'Projects')),
          _StatDivider(),
          Expanded(child: _StatItem(value: '9 Yrs', label: 'Experience')),
          _StatDivider(),
          Expanded(child: _StatItem(value: '4.9', label: 'Rating')),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // "148": 37 Hug × 24 Hug
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            height: 24 / 20,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        // "Projects": 47 Hug × 15 Hug
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            height: 15 / 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// VerticalDivider (1 × 28 | #E2E8F0)
class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 28, color: AppColors.divider);
  }
}

// ───────────────────────── 4. About Me (342 × 113) ─────────────────────────
// 21 (tiêu đề) + 8 + 84 (4 dòng × 21) = 113
class AboutMe extends StatelessWidget {
  const AboutMe({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About Me', style: kSectionTitle),
        SizedBox(height: 8),
        Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and '
          'building high-performance cross-platform applications. Focused on '
          'elegant architecture, intuitive UX, and design systems.',
          style: TextStyle(fontSize: 14, height: 1.5, color: AppColors.textBody),
        ),
      ],
    );
  }
}

// ───────────────────────── 5. Skills & Expertise (342 × 105) ─────────────────────────
// 21 (tiêu đề) + 12 + 32 (hàng chip) + 8 + 32 (hàng chip) = 105
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Skills & Expertise', style: kSectionTitle),
        SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SkillChip(
              label: 'Flutter',
              icon: Icons.flutter_dash,
              bg: Color(0xFFE0F2FE),
              fg: Color(0xFF0369A1),
            ),
            SkillChip(
              label: 'Dart',
              icon: Icons.code,
              bg: Color(0xFFDCFCE7),
              fg: Color(0xFF15803D),
            ),
            SkillChip(
              label: 'Clean Arch',
              icon: Icons.layers,
              bg: Color(0xFFFFE4E6),
              fg: Color(0xFFBE123C),
            ),
            SkillChip(
              label: 'UI/UX',
              icon: Icons.design_services,
              bg: Color(0xFFF3E8FF),
              fg: Color(0xFF7E22CE),
            ),
            SkillChip(
              label: 'Firebase',
              icon: Icons.local_fire_department,
              bg: Color(0xFFFEF3C7),
              fg: Color(0xFFB45309),
            ),
          ],
        ),
      ],
    );
  }
}

/// Chip kỹ năng: cao 32, icon 16 × 16, chữ 13px (cao 16)
class SkillChip extends StatelessWidget {
  const SkillChip({
    super.key,
    required this.label,
    required this.icon,
    required this.bg,
    required this.fg,
  });

  final String label;
  final IconData icon;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              height: 16 / 13,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── 6. Featured Projects (342 × 185) ─────────────────────────
// 21 (tiêu đề) + 12 + 152 (thẻ dự án) = 185
class FeaturedProjects extends StatelessWidget {
  const FeaturedProjects({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Featured Projects', style: kSectionTitle),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ProjectCard(
                image: 'assets/images/project_eshop.png',
                title: 'E-Shop Flutter',
                subtitle: 'Mobile App • 2026',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: ProjectCard(
                image: 'assets/images/project.png',
                title: 'Crypto Vault',
                subtitle: 'Finance • Clean Arch',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Thẻ dự án: 165 × 152 (ảnh 88 + phần chữ 64), bo góc 16
class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  final String image;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 152,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: kCardShadow,
      ),
      foregroundDecoration: outlineDecoration(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image, height: 88, width: double.infinity, fit: BoxFit.cover),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 17 / 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 15 / 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── 7. Contact Information (342 × 192) ─────────────────────────
// 3 dòng × 64 = 192
class ContactCard extends StatelessWidget {
  const ContactCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kCardShadow,
      ),
      foregroundDecoration: outlineDecoration(20),
      child: Material(
        color: Colors.transparent,
        child: Column(
          children: [
            _ContactRow(
              icon: Icons.alternate_email,
              text: 'Contact Information',
              bold: true,
              onTap: () {},
            ),
            _ContactRow(
              icon: Icons.email,
              text: 'alex.rivers@email.com',
              onTap: () {},
            ),
            _ContactRow(
              icon: Icons.phone,
              text: '+81 (90) 1234-5678',
              showDivider: false,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

/// Một dòng liên hệ cao 64: ô icon 36 × 36 + chữ + mũi tên
class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.text,
    required this.onTap,
    this.bold = false,
    this.showDivider = true,
  });

  final IconData icon;
  final String text;
  final VoidCallback onTap;
  final bool bold;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          border: showDivider
              ? const Border(bottom: BorderSide(color: AppColors.pill))
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.pill,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: AppColors.textBody),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: bold ? FontWeight.bold : FontWeight.w400,
                  color: bold ? AppColors.textPrimary : AppColors.textBody,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, size: 20, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
