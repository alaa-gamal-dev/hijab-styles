import 'package:flutter/material.dart';

import '../data.dart';
import '../profile_store.dart';
import '../theme.dart';
import '../widgets/avatar_picker.dart';
import '../widgets/common.dart';
import '../widgets/profile_avatar.dart';
import 'collections.dart';
import 'tools_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.standalone = false});

  final bool standalone;

  Future<void> _editName(BuildContext context) async {
    final ProfileStore profile = ProfileScope.of(context);
    final String? name = await showDialog<String>(
      context: context,
      builder: (BuildContext context) => _NameDialog(initial: profile.name),
    );
    if (name != null) await profile.setName(name);
  }

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final ProfileStore profile = ProfileScope.of(context);
    final SavedStore store = SavedScope.of(context);

    final Widget content = ListView(
      padding: EdgeInsets.fromLTRB(m(20), m(10), m(20), m(120)),
      children: <Widget>[
        Center(
          child: GestureDetector(
            onTap: () => showAvatarPicker(context),
            behavior: HitTestBehavior.opaque,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                const ProfileAvatar(size: 86),
                Positioned(
                  left: 0,
                  bottom: 0,
                  child: Container(
                    width: m(28),
                    height: m(28),
                    decoration: BoxDecoration(
                      color: AppColors.plum,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: m(2)),
                    ),
                    child: Icon(
                      Icons.photo_camera_rounded,
                      size: m(13),
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: m(12)),
        Center(
          child: GestureDetector(
            onTap: () => _editName(context),
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Flexible(
                  child: Text(
                    profile.name,
                    style: m.screenTitle,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: m(7)),
                Icon(Icons.edit_outlined, size: m(16), color: AppColors.plum),
              ],
            ),
          ),
        ),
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
                onTap: () =>
                    Navigator.of(context)
                        .push(smoothRoute<void>(const SavedListScreen())),
              ),
            ),
            SizedBox(width: m(12)),
            Expanded(
              child: _Stat(
                value: '${kStyles.length}',
                label: 'أنماط متاحة',
                onTap: () => Navigator.of(context).push(
                  smoothRoute<void>(const CollectionScreen(category: 'الكل')),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: m(20)),
        SoftCard(
          padding: EdgeInsets.symmetric(vertical: m(4)),
          child: Column(
            children: <Widget>[
              _ProfileRow(
                icon: Icons.edit_outlined,
                title: 'تعديل الاسم',
                onTap: () => _editName(context),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.photo_camera_outlined,
                title: 'تغيير الصورة',
                onTap: () => showAvatarPicker(context),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.bookmark_border_rounded,
                title: 'الأنماط المحفوظة',
                onTap: () =>
                    Navigator.of(context)
                        .push(smoothRoute<void>(const SavedListScreen())),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.notifications_none_rounded,
                title: 'الإشعارات',
                onTap: () =>
                    Navigator.of(context)
                        .push(smoothRoute<void>(const NotificationsScreen())),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.palette_outlined,
                title: 'تفضيلات الألوان',
                onTap: () => Navigator.of(context).push(
                  smoothRoute<void>(
                    const ToolDetailScreen(tool: LifestyleTool.palette),
                  ),
                ),
              ),
              const _Divider(),
              _ProfileRow(
                icon: Icons.info_outline_rounded,
                title: 'عن التطبيق',
                onTap: () => showAboutDialog(
                  context: context,
                  applicationName: 'أنماط لفات الحجاب',
                  applicationVersion: '1.1.0',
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

/// Asks for a new name and returns it, or null when she cancels.
class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.initial});

  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final String name = _controller.text.trim();
    if (name.isEmpty) return;
    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final bool canSave = _controller.text.trim().isNotEmpty;

    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(m(22))),
      title: Text('اسمك', style: m.sectionTitle, textAlign: TextAlign.center),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        maxLength: 24,
        style: m.screenTitle.copyWith(fontSize: m(19)),
        cursorColor: AppColors.plum,
        decoration: InputDecoration(
          counterText: '',
          hintText: 'اكتبي اسمك',
          hintStyle: m.listSub,
          filled: true,
          fillColor: AppColors.cardLight.withValues(alpha: 0.45),
          contentPadding: EdgeInsets.symmetric(
            horizontal: m(14),
            vertical: m(12),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(m(14)),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(m(14)),
            borderSide: BorderSide(color: AppColors.plum, width: m(1.4)),
          ),
        ),
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _save(),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('إلغاء', style: m.listSub.copyWith(fontSize: m(13.5))),
        ),
        TextButton(
          onPressed: canSave ? _save : null,
          child: Text(
            'حفظ',
            style: m.listTitle.copyWith(
              color: canSave ? AppColors.plum : AppColors.inkMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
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
  const _ProfileRow({
    required this.icon,
    required this.title,
    required this.onTap,
  });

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
              child: Text(
                title,
                style: m.listTitle,
                textAlign: TextAlign.right,
              ),
            ),
            Icon(
              Icons.arrow_back_ios_new_rounded,
              size: m(14),
              color: AppColors.inkMuted,
            ),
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
