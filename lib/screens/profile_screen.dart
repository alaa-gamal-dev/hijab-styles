import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'collections.dart';
import 'tools_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.standalone = false});

  final bool standalone;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final SavedStore store = SavedScope.of(context);

    final Widget content = ListView(
      padding: EdgeInsets.fromLTRB(m(20), m(10), m(20), m(120)),
      children: <Widget>[
        Center(
          child: Container(
            width: m(86),
            height: m(86),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: m(3)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: const Color(0xFF6B4A63).withValues(alpha: 0.16),
                  blurRadius: m(18),
                  offset: Offset(0, m(8)),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset('assets/images/avatar.jpg', fit: BoxFit.cover),
            ),
          ),
        ),
        SizedBox(height: m(12)),
        Text('سارة', style: m.screenTitle, textAlign: TextAlign.center),
        SizedBox(height: m(4)),
        Text(
          'تحب الأنماط الناعمة والألوان الهادئة',
          style: m.body.copyWith(fontSize: m(12)),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: m(20)),
        Row(
          children: <Widget>[
            Expanded(
              child: _Stat(
                value: '${store.ids.length}',
                label: 'أنماط محفوظة',
                onTap: () => Navigator.of(context).push(
                  smoothRoute<void>(const SavedListScreen()),
                ),
              ),
            ),
            SizedBox(width: m(12)),
            const Expanded(child: _Stat(value: '10', label: 'أنماط متاحة')),
          ],
        ),
        SizedBox(height: m(20)),
        SoftCard(
          padding: EdgeInsets.symmetric(vertical: m(4)),
          child: Column(
            children: <Widget>[
              _ProfileRow(
                icon: Icons.bookmark_border_rounded,
                title: 'الأنماط المحفوظة',
                onTap: () => Navigator.of(context).push(
                  smoothRoute<void>(const SavedListScreen()),
                ),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.notifications_none_rounded,
                title: 'الإشعارات',
                onTap: () => Navigator.of(context).push(
                  smoothRoute<void>(const NotificationsScreen()),
                ),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.palette_outlined,
                title: 'تفضيلات الألوان',
                onTap: () => Navigator.of(context).push(
                  smoothRoute<void>(const ToolDetailScreen(tool: LifestyleTool.palette)),
                ),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.info_outline_rounded,
                title: 'عن التطبيق',
                onTap: () => showAboutDialog(
                  context: context,
                  applicationName: 'أنماط لفات الحجاب',
                  applicationVersion: '1.0.0',
                ),
              ),
            ],
          ),
        ),
      ],
    );

    if (!standalone) return content;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              const PageHeader(title: 'حسابي'),
              Expanded(child: content),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, this.onTap});

  final String value;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return SoftCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(vertical: m(16)),
      child: Column(
        children: <Widget>[
          Text(value, style: m.screenTitle.copyWith(fontSize: m(22))),
          SizedBox(height: m(4)),
          Text(label, style: m.listSub),
        ],
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.icon, required this.title, required this.onTap});

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: m(14), vertical: m(14)),
        child: Row(
          children: <Widget>[
            Icon(icon, size: m(20), color: AppColors.plum),
            SizedBox(width: m(12)),
            Expanded(
              child: Text(title, style: m.listTitle, textAlign: TextAlign.right),
            ),
            Icon(Icons.arrow_back_ios_new_rounded, size: m(14), color: AppColors.inkMuted),
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: m(14)),
      child: Container(height: m(1), color: AppColors.border),
    );
  }
}
