import 'package:flutter/material.dart';

// ─── Model ────────────────────────────────────────────────────────────────────

class CarouselItem {
  final String image;
  final String title;
  final String description;

  const CarouselItem({
    required this.image,
    required this.title,
    required this.description,
  });
}

class CategoryItem {
  final String name;
  final IconData icon;

  const CategoryItem({required this.name, required this.icon});
}

class DestinationItem {
  final String title;
  final String image;
  final double rating;
  final String location;
  final String? category;
  final bool isPopular;

  const DestinationItem({
    required this.title,
    required this.image,
    required this.rating,
    required this.location,
    this.category,
    this.isPopular = false,
  });
}

class EventItem {
  final String title;
  final String image;
  final String date;
  final String location;
  final String? category;
  final String? price;

  const EventItem({
    required this.title,
    required this.image,
    required this.date,
    required this.location,
    this.category,
    this.price,
  });
}

// ─── Data ─────────────────────────────────────────────────────────────────────

class DummyData {
  static const List<CarouselItem> carouselItems = [
    CarouselItem(
      image: 'assets/images/slider1.png',
      title: 'Welcome to Batam',
      description: 'Discover the beauty of the island',
    ),
    CarouselItem(
      image: 'assets/images/slider2.png',
      title: 'Mega Wisata Ocarina',
      description: 'Explore our premium attractions',
    ),
    CarouselItem(
      image: 'assets/images/slider3.png',
      title: 'Pantai Nongsa',
      description: 'Enjoy the pristine beaches',
    ),
  ];

  static const List<CategoryItem> destinationCategories = [
    CategoryItem(name: 'Pantai', icon: Icons.beach_access_rounded),
    CategoryItem(name: 'Café', icon: Icons.coffee_rounded),
    CategoryItem(name: 'Park', icon: Icons.nature_people_rounded),
    CategoryItem(name: 'Mall', icon: Icons.shopping_bag_rounded),
    CategoryItem(name: 'Hotel', icon: Icons.hotel_rounded),
    CategoryItem(name: 'Historical', icon: Icons.museum_rounded),
    CategoryItem(name: 'Kuliner', icon: Icons.food_bank_rounded),
  ];

  static const List<CategoryItem> eventCategories = [
    CategoryItem(name: 'Bazzar', icon: Icons.ramen_dining_rounded),
    CategoryItem(name: 'Music', icon: Icons.music_note_rounded),
    CategoryItem(name: 'Religi', icon: Icons.church_rounded),
    CategoryItem(name: 'Kultur', icon: Icons.theater_comedy),
    CategoryItem(name: 'Sport', icon: Icons.sports_baseball_rounded),
    CategoryItem(name: 'Sosial', icon: Icons.auto_stories_rounded),
    CategoryItem(name: 'Edukasi', icon: Icons.school),
  ];

  static const List<DestinationItem> destinations = [
    DestinationItem(
      title: 'Mega Wisata Ocarina',
      image: 'assets/images/slider2.png',
      rating: 4.8,
      location: 'Batam',
      isPopular: true,
    ),
    DestinationItem(
      title: 'Pantai Nongsa',
      image: 'assets/images/slider3.png',
      rating: 4.7,
      category: 'Pantai',
      location: 'Batam',
      isPopular: true,
    ),
    DestinationItem(
      title: 'Jembatan Barelang',
      image: 'assets/images/slider1.png',
      rating: 4.9,
      location: 'Batam',
      isPopular: true,
    ),
    DestinationItem(
      title: 'Nagoya Hill Mall',
      image: 'assets/images/slider2.png',
      rating: 4.6,
      category: 'Mall',
      location: 'Batam',
      isPopular: true,
    ),
    DestinationItem(
      title: 'Welcome Monument',
      image: 'assets/images/slider1.png',
      rating: 4.5,
      location: 'Batam',
    ),
    DestinationItem(
      title: 'Harbor Bay',
      image: 'assets/images/slider3.png',
      rating: 4.4,
      location: 'Batam',
    ),
    DestinationItem(
      title: 'Joyful Café',
      image: 'assets/images/slider1.png',
      rating: 4.7,
      category: 'Café',
      location: 'Batam',
    ),
    DestinationItem(
      title: 'Mercure Hotel',
      image: 'assets/images/slider2.png',
      rating: 4.8,
      category: 'Hotel',
      location: 'Batam',
    ),
  ];

  static const List<EventItem> events = [
    EventItem(
      title: 'Konser Blackpink',
      image: 'assets/images/slider2.png',
      date: '20 Juli 2025',
      location: 'Batam',
      category: 'Music',
    ),
    EventItem(
      title: 'Rumah Dhafin',
      image: 'assets/images/slider3.png',
      date: '15 Agustus 2025',
      location: 'Batam',
      category: 'Kultur',
    ),
    EventItem(
      title: 'Jembatan Rikardo',
      image: 'assets/images/slider1.png',
      date: '10 September 2025',
      location: 'Batam',
      category: 'Religi',
    ),
    EventItem(
      title: 'Konser King Arif',
      image: 'assets/images/slider2.png',
      date: '5 Oktober 2025',
      location: 'Batam',
      category: 'Music',
    ),
    EventItem(
      title: 'Welcome To Piayu',
      image: 'assets/images/slider1.png',
      date: '1 November 2025',
      location: 'Batam',
      price: 'Rp 110K',
    ),
    EventItem(
      title: 'Kapal Laut',
      image: 'assets/images/slider3.png',
      date: '12 November 2025',
      location: 'Batam',
      price: 'Rp 510K',
    ),
    EventItem(
      title: 'Sinaga Café Festival',
      image: 'assets/images/slider1.png',
      date: '20 Desember 2025',
      location: 'Batam',
      category: 'Bazzar',
    ),
    EventItem(
      title: 'Habil Besi',
      image: 'assets/images/slider2.png',
      date: '25 Desember 2025',
      location: 'Batam',
      category: 'Bazzar',
      price: 'Rp 50K',
    ),
  ];
}