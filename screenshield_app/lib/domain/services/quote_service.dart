import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';

class Quote {
  final String text;
  final String author;

  const Quote({required this.text, required this.author});

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['text'] as String,
      author: json['author'] as String,
    );
  }
}

class QuoteService {
  final _random = Random();
  List<Quote> _quotes = [];
  int _lastIndex = -1;

  Future<void> loadQuotes() async {
    if (_quotes.isNotEmpty) return;
    try {
      final jsonString = await rootBundle.loadString('assets/quotes.json');
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      _quotes = jsonList
          .map((e) => Quote.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      _quotes = [
        const Quote(
          text: 'Focus on being productive instead of busy.',
          author: 'Tim Ferriss',
        ),
      ];
    }
  }

  Quote getRandomQuote() {
    if (_quotes.isEmpty) {
      return const Quote(
        text: 'Focus on being productive instead of busy.',
        author: 'Tim Ferriss',
      );
    }

    int index;
    do {
      index = _random.nextInt(_quotes.length);
    } while (index == _lastIndex && _quotes.length > 1);

    _lastIndex = index;
    return _quotes[index];
  }

  /// Get a long quote suitable for typing challenge (100+ chars).
  Quote getLongQuote() {
    final longQuotes = _quotes.where((q) => q.text.length >= 100).toList();
    if (longQuotes.isEmpty) return getRandomQuote();
    return longQuotes[_random.nextInt(longQuotes.length)];
  }
}
