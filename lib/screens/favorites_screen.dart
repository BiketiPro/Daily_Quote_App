import 'package:flutter/material.dart';
import '../services/quote_service.dart';
import '../widgets/quote_card.dart';


class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final svc = QuoteService.instance;


    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: ValueListenableBuilder(
        valueListenable: svc.favorites,
        builder: (context, list, _) {
          final quotes = list;
          if (quotes.isEmpty) {
            return const Center(child: Text('No favorites yet. Tap the heart on a quote.'));
          }
          return ListView.builder(
            itemCount: quotes.length,
            itemBuilder: (context, index) {
              final q = quotes[index];
              return Dismissible(
                key: ValueKey(q.text),
                background: Container(color: Colors.redAccent.withOpacity(0.15)),
                onDismissed: (_) => svc.toggleFavorite(q),
                child: QuoteCard(
                  quote: q,
                  isFavorite: true,
                  onFavorite: () => svc.toggleFavorite(q),
                ),
              );
            },
          );
        },
      ),
    );
  }
}