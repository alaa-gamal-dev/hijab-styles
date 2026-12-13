import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../profile_store.dart';
import '../theme.dart';

/// Opens the picture chooser: the illustrated suggestions plus, on a phone, her
/// own photos.
Future<void> showAvatarPicker(BuildContext context) {
  final ProfileStore store = ProfileScope.of(context);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.plumDeep.withValues(alpha: 0.34),
    builder: (BuildContext context) => _AvatarSheet(store: store),
  );
}

class _AvatarSheet extends StatefulWidget {
  const _AvatarSheet({required this.store});

  final ProfileStore store;

  @override
  State<_AvatarSheet> createState() => _AvatarSheetState();
}

class _AvatarSheetState extends State<_AvatarSheet> {
  bool _busy = false;
  String? _error;

  /// Reads her picked photo, shrinks it to a square-friendly 384 px and hands
  /// the bytes to the store, so it survives a restart without a big file.
  Future<void> _pickPhoto() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final XFile? picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1400,
        maxHeight: 1400,
        imageQuality: 92,
      );
      if (picked == null) {
        if (mounted) setState(() => _busy = false);
        return;
      }
      final Uint8List raw = await picked.readAsBytes();
      final Uint8List? shrunk = await _shrink(raw);
      if (shrunk == null) {
        if (mounted) {
          setState(() {
            _busy = false;
            _error = 'مقدرناش نقرا الصورة دي، جرّبي صورة تانية.';
          });
        }
        return;
      }
      await widget.store.setPhoto(shrunk);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = 'مقدرناش نفتح الصور دلوقتي. جرّبي تاني.';
        });
      }
    }
  }

  Future<Uint8List?> _shrink(Uint8List bytes) async {
    final ui.Codec codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: 384,
    );
    final ui.FrameInfo frame = await codec.getNextFrame();
    final ByteData? data = await frame.image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    frame.image.dispose();
    codec.dispose();
    return data?.buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final ProfileStore store = widget.store;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.82,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(m(26))),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(height: m(10)),
            Container(
              width: m(44),
              height: m(4),
              decoration: BoxDecoration(
                color: AppColors.borderStrong,
                borderRadius: BorderRadius.circular(m(2)),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(m(20), m(14), m(12), 0),
              child: Row(
                children: <Widget>[
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    behavior: HitTestBehavior.opaque,
                    child: Icon(
                      Icons.close_rounded,
                      size: m(22),
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const Spacer(),
                  Text('صورة الحساب', style: m.sectionTitle),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(m(20), m(6), m(20), m(14)),
              child: Text(
                'اختاري صورة من الاقتراحات، أو من صورك.',
                style: m.listSub,
                textAlign: TextAlign.right,
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(m(20), 0, m(20), m(14)),
              child: _GalleryButton(
                busy: _busy,
                onTap: _busy ? null : _pickPhoto,
              ),
            ),
            if (_error != null)
              Padding(
                padding: EdgeInsets.fromLTRB(m(20), 0, m(20), m(10)),
                child: Text(
                  _error!,
                  style: m.listSub.copyWith(color: const Color(0xFFB4557A)),
                  textAlign: TextAlign.right,
                ),
              ),
            Flexible(
              child: GridView.builder(
                padding: EdgeInsets.fromLTRB(m(16), 0, m(16), m(18)),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: m(10),
                  mainAxisSpacing: m(14),
                  childAspectRatio: 0.78,
                ),
                itemCount: kAvatarPresets.length,
                itemBuilder: (BuildContext context, int index) {
                  final AvatarPreset preset = kAvatarPresets[index];
                  return _PresetTile(
                    preset: preset,
                    selected: store.avatarId == preset.id && !store.hasPhoto,
                    onTap: () async {
                      await store.setPreset(preset.id);
                      if (context.mounted) Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GalleryButton extends StatelessWidget {
  const _GalleryButton({required this.busy, required this.onTap});

  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: m(14), vertical: m(12)),
        decoration: BoxDecoration(
          color: AppColors.cardLight.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(m(16)),
          border: Border.all(color: AppColors.borderStrong, width: m(1)),
        ),
        child: Row(
          children: <Widget>[
            Icon(
              Icons.add_photo_alternate_outlined,
              size: m(20),
              color: AppColors.plum,
            ),
            SizedBox(width: m(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text('من صور الموبايل', style: m.listTitle),
                  SizedBox(height: m(2)),
                  Text('هتتظبط وتتحفظ مع التطبيق', style: m.listSub),
                ],
              ),
            ),
            if (busy)
              SizedBox(
                width: m(16),
                height: m(16),
                child: CircularProgressIndicator(
                  strokeWidth: m(2),
                  color: AppColors.plum,
                ),
              )
            else
              Icon(
                Icons.arrow_back_ios_new_rounded,
                size: m(13),
                color: AppColors.inkMuted,
              ),
          ],
        ),
      ),
    );
  }
}

class _PresetTile extends StatelessWidget {
  const _PresetTile({
    required this.preset,
    required this.selected,
    required this.onTap,
  });

  final AvatarPreset preset;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Container(
                width: m(64),
                height: m(64),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? AppColors.plum : AppColors.borderStrong,
                    width: m(selected ? 2.5 : 1.5),
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    preset.asset,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
              if (selected)
                Positioned(
                  left: -m(2),
                  bottom: -m(2),
                  child: Container(
                    width: m(20),
                    height: m(20),
                    decoration: BoxDecoration(
                      color: AppColors.plum,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: m(1.5)),
                    ),
                    child: Icon(
                      Icons.check_rounded,
                      size: m(12),
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: m(6)),
          Text(
            preset.label,
            style: m.listSub.copyWith(
              color: selected ? AppColors.plum : AppColors.inkSoft,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
