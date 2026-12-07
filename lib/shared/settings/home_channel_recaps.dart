import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../theme/theme_provider.dart';

const _key = 'home-channel-recaps';

/// Whether Home also recaps ordinary unread channel messages, one card per
/// unmuted channel. Off by default: Home otherwise lists only DMs, Solo
/// updates and activity addressed to the viewer.
final homeChannelRecaps = NotifierProvider<HomeChannelRecaps, bool>(
  HomeChannelRecaps.new,
);

class HomeChannelRecaps extends Notifier<bool> {
  @override
  bool build() => ref.watch(savedPrefsProvider).getBool(_key) ?? false;

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await ref.read(savedPrefsProvider).setBool(_key, enabled);
  }
}
