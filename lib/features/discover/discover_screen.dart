import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models/curiosity_card.dart';
import 'data/mock_cards.dart';
import 'providers/discover_session_provider.dart';

final currentCardProvider = StateProvider<int>((ref) => 0);

class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentCardProvider);

    final CuriosityCard card = mockCards[currentIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Discover'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          Expanded(
            child: Center(
              child: Container(
                width: 320,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      card.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      card.description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 16),

                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      children: card.tags.map((tag) {
                        return Chip(label: Text('#$tag'));
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.close, size: 40, color: Colors.red),
                  onPressed: () {
                    ref.read(discoverSessionProvider.notifier).dismiss(card);
                    _nextCard(ref);
                  },
                ),
                IconButton(
                  icon: const Icon(
                    Icons.lightbulb,
                    size: 40,
                    color: Colors.yellow,
                  ),
                  onPressed: () {
                    ref.read(discoverSessionProvider.notifier).curious(card);
                    _nextCard(ref);
                  },
                ),
                IconButton(
                  icon: const Icon(
                    Icons.favorite,
                    size: 40,
                    color: Colors.green,
                  ),
                  onPressed: () {
                    ref.read(discoverSessionProvider.notifier).like(card);
                    _nextCard(ref);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _nextCard(WidgetRef ref) {
    final current = ref.read(currentCardProvider);
    final next = (current + 1) % mockCards.length;
    ref.read(currentCardProvider.notifier).state = next;

    // ignore: avoid_print
    print(ref.read(discoverSessionProvider).toString());
  }
}
