import 'package:flutter/material.dart';

class UserModel {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final List<String> favorites;
  final List<String> wishlist;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    this.favorites = const [],
    this.wishlist = const [],
  });
}

class TouristPlace {
  final String id;
  final String name;
  final String division;
  final String district;
  final String description;
  final String history;
  final Color color;
  final double entryFee;
  final String openingHours;
  final double rating;
  final int totalReviews;
  final List<String> categories;

  TouristPlace({
    required this.id,
    required this.name,
    required this.division,
    required this.district,
    required this.description,
    required this.history,
    required this.color,
    required this.entryFee,
    required this.openingHours,
    required this.rating,
    required this.totalReviews,
    required this.categories,
  });
}

class Hotel {
  final String id;
  final String name;
  final String location;
  final Color color;
  final double rating;
  final int pricePerNight;
  final List<String> amenities;

  Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.color,
    required this.rating,
    required this.pricePerNight,
    required this.amenities,
  });
}

class BookingItem {
  final String id;
  final String type;
  final String title;
  final DateTime date;
  final double amount;
  final String status;

  BookingItem({
    required this.id,
    required this.type,
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class Message {
  final String id;
  final String sender;
  final String message;
  final DateTime time;
  final bool isMe;

  Message({
    required this.id,
    required this.sender,
    required this.message,
    required this.time,
    required this.isMe,
  });
}
