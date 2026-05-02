import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/curiosity_card.dart';

class DiscoverSession {
  final List<CuriosityCard> liked;
  final List<CuriosityCard> curious;
  final List<CuriosityCard> dismissed;

  const DiscoverSession({
    this.liked = const [],
    this.curious = const [],
    this.dismissed = const [],
  });

  DiscoverSession copyWith({
    List<CuriosityCard>? liked,
    List<CuriosityCard>? curious,
    List<CuriosityCard>? dismissed,
  }) {
    return DiscoverSession(
      liked: liked ?? this.liked,
      curious: curious ?? this.curious,
      dismissed: dismissed ?? this.dismissed,
    );
  }
}

class DiscoverSessionNotifier extends StateNotifier<DiscoverSession> {
  DiscoverSessionNotifier() : super(const DiscoverSession());

  void like(CuriosityCard card) {
    state = state.copyWith(
      liked: [...state.liked, card],
    );
  }

  void curious(CuriosityCard card) {
    state = state.copyWith(
      curious: [...state.curious, card],
    );
  }

  void dismiss(CuriosityCard card) {
    state = state.copyWith(
      dismissed: [...state.dismissed, card],
    );
  }
}

final discoverSessionProvider =
    StateNotifierProvider<DiscoverSessionNotifier, DiscoverSession>((ref) {
  return DiscoverSessionNotifier();
});