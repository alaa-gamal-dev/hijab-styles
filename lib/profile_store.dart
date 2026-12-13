import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One illustrated profile picture the app offers. They are drawn in the same
/// flat vector style and mauve palette as the rest of the artwork, so every
/// suggestion looks like it belongs to the app.
class AvatarPreset {
  const AvatarPreset({
    required this.id,
    required this.label,
    required this.asset,
  });

  final String id;
  final String label;
  final String asset;
}

const List<AvatarPreset> kAvatarPresets = <AvatarPreset>[
  AvatarPreset(
    id: 'lavender',
    label: 'موڤ',
    asset: 'assets/images/avatars/av_00.jpg',
  ),
  AvatarPreset(
    id: 'rose',
    label: 'وردي',
    asset: 'assets/images/avatars/av_01.jpg',
  ),
  AvatarPreset(
    id: 'sage',
    label: 'زيتي',
    asset: 'assets/images/avatars/av_02.jpg',
  ),
  AvatarPreset(
    id: 'plum',
    label: 'برقوقي',
    asset: 'assets/images/avatars/av_03.jpg',
  ),
  AvatarPreset(
    id: 'ivory',
    label: 'عاجي',
    asset: 'assets/images/avatars/av_04.jpg',
  ),
  AvatarPreset(
    id: 'turban',
    label: 'توربان',
    asset: 'assets/images/avatars/av_05.jpg',
  ),
  AvatarPreset(
    id: 'terracotta',
    label: 'طيني',
    asset: 'assets/images/avatars/av_06.jpg',
  ),
  AvatarPreset(
    id: 'navy',
    label: 'كحلي',
    asset: 'assets/images/avatars/av_07.jpg',
  ),
  AvatarPreset(
    id: 'blush',
    label: 'زهري',
    asset: 'assets/images/avatars/av_08.jpg',
  ),
  AvatarPreset(
    id: 'olive',
    label: 'زيتوني',
    asset: 'assets/images/avatars/av_09.jpg',
  ),
  AvatarPreset(
    id: 'burgundy',
    label: 'نبيتي',
    asset: 'assets/images/avatars/av_10.jpg',
  ),
  AvatarPreset(
    id: 'sky',
    label: 'سماوي',
    asset: 'assets/images/avatars/av_11.jpg',
  ),
  AvatarPreset(
    id: 'white',
    label: 'أبيض',
    asset: 'assets/images/avatars/av_12.jpg',
  ),
  AvatarPreset(
    id: 'mauve',
    label: 'توتي',
    asset: 'assets/images/avatars/av_13.jpg',
  ),
  AvatarPreset(
    id: 'teal',
    label: 'فيروزي',
    asset: 'assets/images/avatars/av_14.jpg',
  ),
];

/// Her name and profile picture, kept on the device so both survive a restart.
class ProfileStore extends ChangeNotifier {
  static const String defaultName = 'آلاء';

  static const String _nameKey = 'profile.name';
  static const String _avatarKey = 'profile.avatar';
  static const String _photoKey = 'profile.photo';

  String _name = defaultName;
  String _avatarId = kAvatarPresets.first.id;
  Uint8List? _photo;

  String get name => _name;
  String get avatarId => _avatarId;
  Uint8List? get photo => _photo;
  bool get hasPhoto => _photo != null;

  AvatarPreset get avatar => kAvatarPresets.firstWhere(
    (AvatarPreset p) => p.id == _avatarId,
    orElse: () => kAvatarPresets.first,
  );

  /// The picture every avatar widget paints: her own photo when she picked
  /// one from the phone, otherwise the chosen suggestion.
  ImageProvider get image =>
      _photo != null ? MemoryImage(_photo!) : AssetImage(avatar.asset);

  Future<void> load() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? savedName = prefs.getString(_nameKey)?.trim();
    if (savedName != null && savedName.isNotEmpty) _name = savedName;
    final String? savedAvatar = prefs.getString(_avatarKey);
    if (savedAvatar != null &&
        kAvatarPresets.any((AvatarPreset p) => p.id == savedAvatar)) {
      _avatarId = savedAvatar;
    }
    final String? savedPhoto = prefs.getString(_photoKey);
    if (savedPhoto != null) {
      try {
        _photo = base64Decode(savedPhoto);
      } catch (_) {
        _photo = null;
      }
    }
    notifyListeners();
  }

  /// Saves a new name. Returns false when the text is blank, so the caller can
  /// keep the old name and tell her.
  Future<bool> setName(String value) async {
    final String name = value.trim();
    if (name.isEmpty) return false;
    if (name != _name) {
      _name = name;
      notifyListeners();
    }
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    return true;
  }

  Future<void> setPreset(String id) async {
    if (!kAvatarPresets.any((AvatarPreset p) => p.id == id)) return;
    _avatarId = id;
    _photo = null;
    notifyListeners();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_avatarKey, id);
    await prefs.remove(_photoKey);
  }

  Future<void> setPhoto(Uint8List bytes) async {
    _photo = bytes;
    notifyListeners();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_photoKey, base64Encode(bytes));
  }
}

class ProfileScope extends InheritedNotifier<ProfileStore> {
  const ProfileScope({
    super.key,
    required ProfileStore store,
    required super.child,
  }) : super(notifier: store);

  static ProfileStore of(BuildContext context) {
    final ProfileScope? scope = context
        .dependOnInheritedWidgetOfExactType<ProfileScope>();
    return scope!.notifier!;
  }
}
