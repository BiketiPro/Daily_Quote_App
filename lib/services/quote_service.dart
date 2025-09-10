import 'package:flutter/material.dart';
import 'dart:math';
import '../models/quote.dart';

class QuoteService {
  QuoteService._();
  static final QuoteService instance = QuoteService._();
  final Random _random = Random();

  final List<Quote> _quotes = const [
    Quote(text: "Believe you can and you're halfway there.", author: "T. Roosevelt"),
    Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"),
    Quote(text: "Don’t watch the clock; do what it does. Keep going.", author: "Sam Levenson"),
    Quote(text: "Dream bigger. Do bigger.", author: "Unknown"),
  ];

  //Reactive favorites store shared across screens 
  final ValueNotifier<List<Quote>> favorites = ValueNotifier<List<Quote>>([]);

  Quote getRandomQuote() => _quotes[_random.nextInt(_quotes.length)];

  bool isFavorite(Quote q) => favorites.value.contains(q);

  void toggleFavorite(Quote q) {
    final list = List<Quote>.from(favorites.value);
    if (list.contains(q)) {
      list.remove(q);
    } else {
      list.add(q);
    }
    favorites.value = list;
  }
}
