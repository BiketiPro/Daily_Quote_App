import 'package:flutter/material.dart';

class Quote  {
  final String text;
  final String author;

  const Quote({required this.text, required this.author});

  Map<String, dynamic> toMap() => {'text' : text, 'author': author};

  factory Quote.fromMap(Map<String, dynamic> map) =>
      Quote(text: map['text'] as String, author: map['author'] as String);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Quote && runtimeType == other.runtimeType && text == other.text && author == other.author;

  @override
  // TODO: implement hashCode
  int get hashCode => text.hashCode ^ author.hashCode;
}