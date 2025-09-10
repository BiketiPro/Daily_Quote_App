import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../routes/app_routes.dart';
import '../services/quote_service.dart';
import '../widgets/quote_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Quote _current;

  @override
  void initState() {
    super.initState();
    _current = QuoteService.instance.getRandomQuote();
  }

  void _nextQuote() {
    setState(() {
      _current = QuoteService.instance.getRandomQuote();
    });
  }

  @override
  Widget build(BuildContext context) {
    final svc = QuoteService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Quote'),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            onPressed: () => Navigator.pushNamed(context, Routes.about),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: Center(
        child: QuoteCard(
          quote: _current,
          isFavorite: svc.isFavorite(_current),
          onFavorite: () {
            setState(() {
              svc.toggleFavorite(_current);
            });
            final snackText = svc.isFavorite(_current)
                ? 'Added to favorites'
                : 'Removed from favorites';
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(snackText), duration: const Duration(milliseconds: 800),
                ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _nextQuote,
        icon: const Icon(Icons.refresh),
        label: const Text('Text Quote'),
      ),
    );
  }
}
