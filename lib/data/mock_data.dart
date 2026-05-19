import 'package:flutter/material.dart';
import 'package:deshexplorer/models/app_models.dart';

class MockData {
  static UserModel currentUser = UserModel(
    id: 'user1',
    email: 'traveler@deshexplorer.com',
    name: 'Md. Traveler',
    photoUrl: null,
    favorites: ['place1', 'place3'],
    wishlist: ['hotel1', 'place5'],
  );

  static List<Color> placeColors = [
    Colors.blue.shade400,
    Colors.green.shade400,
    Colors.orange.shade400,
    Colors.purple.shade400,
    Colors.red.shade400,
    Colors.teal.shade400,
    Colors.indigo.shade400,
    Colors.pink.shade400,
    Colors.amber.shade400,
    Colors.cyan.shade400,
  ];

  static List<TouristPlace> touristPlaces = [
    TouristPlace(
      id: 'place1',
      name: 'Cox\'s Bazar Sea Beach',
      division: 'Chittagong',
      district: 'Cox\'s Bazar',
      description: 'World\'s longest natural sea beach stretching 120 km. Enjoy the stunning sunset and fresh seafood.',
      history: 'Named after Captain Hiram Cox, an officer of British East India Company. It became famous for its natural beauty in the 18th century.',
      color: Colors.blue.shade400,
      entryFee: 0,
      openingHours: '24/7',
      rating: 4.8,
      totalReviews: 12500,
      categories: ['Beach', 'Nature', 'Adventure'],
    ),
    TouristPlace(
      id: 'place2',
      name: 'Sundarbans Mangrove Forest',
      division: 'Khulna',
      district: 'Khulna',
      description: 'Largest mangrove forest in the world, home to Royal Bengal Tigers and spotted deer.',
      history: 'UNESCO World Heritage Site since 1997. The forest has been protected for over 100 years.',
      color: Colors.green.shade700,
      entryFee: 500,
      openingHours: '8:00 AM - 5:00 PM',
      rating: 4.9,
      totalReviews: 8900,
      categories: ['Forest', 'Wildlife', 'Nature'],
    ),
    TouristPlace(
      id: 'place3',
      name: 'Srimangal Tea Gardens',
      division: 'Sylhet',
      district: 'Moulvibazar',
      description: 'Beautiful tea gardens known as the tea capital of Bangladesh with rolling green hills.',
      history: 'Tea cultivation started here in 1854. Known as the "Tea Capital" of Bangladesh.',
      color: Colors.green.shade400,
      entryFee: 100,
      openingHours: '9:00 AM - 4:00 PM',
      rating: 4.7,
      totalReviews: 6700,
      categories: ['Garden', 'Nature', 'Relaxation'],
    ),
    TouristPlace(
      id: 'place4',
      name: 'Jaflong',
      division: 'Sylhet',
      district: 'Sylhet',
      description: 'Scenic beauty with hills, river, and stones. Perfect for photography enthusiasts.',
      history: 'Zero point of Bangladesh-India border. Known for its stone collection and crystal clear water.',
      color: Colors.teal.shade400,
      entryFee: 50,
      openingHours: '8:00 AM - 6:00 PM',
      rating: 4.6,
      totalReviews: 5400,
      categories: ['Hill', 'River', 'Scenic'],
    ),
    TouristPlace(
      id: 'place5',
      name: 'Saint Martin\'s Island',
      division: 'Chittagong',
      district: 'Cox\'s Bazar',
      description: 'Only coral island in Bangladesh with crystal clear blue water and coral reefs.',
      history: 'Named after British Saint Martin. The island has unique coral formations and marine life.',
      color: Colors.cyan.shade400,
      entryFee: 200,
      openingHours: '24/7',
      rating: 4.9,
      totalReviews: 14300,
      categories: ['Island', 'Beach', 'Snorkeling'],
    ),
    TouristPlace(
      id: 'place6',
      name: 'Mahasthangarh',
      division: 'Rajshahi',
      district: 'Bogra',
      description: 'Oldest archaeological site in Bangladesh dating back to 3rd century BC.',
      history: 'Ancient capital of Pundravardhana. One of the earliest urban archaeological sites in Bangladesh.',
      color: Colors.brown.shade400,
      entryFee: 50,
      openingHours: '9:00 AM - 5:00 PM',
      rating: 4.5,
      totalReviews: 3200,
      categories: ['Historical', 'Archaeological'],
    ),
    TouristPlace(
      id: 'place7',
      name: 'Rangamati Hill Tracts',
      division: 'Chittagong',
      district: 'Rangamati',
      description: 'Beautiful hills, lakes, and indigenous culture in the Chittagong Hill Tracts.',
      history: 'Home to several indigenous communities. Kaptai Lake is man-made from the 1960s.',
      color: Colors.deepPurple.shade400,
      entryFee: 150,
      openingHours: '8:00 AM - 6:00 PM',
      rating: 4.7,
      totalReviews: 4800,
      categories: ['Hill', 'Lake', 'Culture'],
    ),
    TouristPlace(
      id: 'place8',
      name: 'Lalbagh Fort',
      division: 'Dhaka',
      district: 'Dhaka',
      description: 'Mughal fort complex from the 17th century in Old Dhaka.',
      history: 'Built in 1678 by Prince Muhammad Azam. Unfinished fort with rich Mughal architecture.',
      color: Colors.orange.shade800,
      entryFee: 100,
      openingHours: '10:00 AM - 6:00 PM',
      rating: 4.4,
      totalReviews: 9500,
      categories: ['Historical', 'Architecture'],
    ),
  ];

  static List<Hotel> hotels = [
    Hotel(
      id: 'hotel1',
      name: 'Sea Pearl Beach Resort',
      location: 'Cox\'s Bazar',
      color: Colors.blue.shade300,
      rating: 4.5,
      pricePerNight: 5000,
      amenities: ['Pool', 'Spa', 'Restaurant', 'WiFi', 'Parking'],
    ),
    Hotel(
      id: 'hotel2',
      name: 'Grand Sultan Tea Resort',
      location: 'Srimangal',
      color: Colors.green.shade300,
      rating: 4.7,
      pricePerNight: 8000,
      amenities: ['Garden', 'Restaurant', 'WiFi', 'Room Service'],
    ),
    Hotel(
      id: 'hotel3',
      name: 'Pan Pacific Sonargaon',
      location: 'Dhaka',
      color: Colors.amber.shade300,
      rating: 4.8,
      pricePerNight: 12000,
      amenities: ['Pool', 'Spa', 'Gym', 'Restaurant', 'Bar', 'WiFi'],
    ),
    Hotel(
      id: 'hotel4',
      name: 'Nirvana Inn',
      location: 'Sylhet',
      color: Colors.purple.shade300,
      rating: 4.3,
      pricePerNight: 3500,
      amenities: ['Restaurant', 'WiFi', 'Parking'],
    ),
    Hotel(
      id: 'hotel5',
      name: 'Hotel The Cox Today',
      location: 'Cox\'s Bazar',
      color: Colors.orange.shade300,
      rating: 4.4,
      pricePerNight: 4200,
      amenities: ['Pool', 'Restaurant', 'WiFi', 'Beach Access'],
    ),
    Hotel(
      id: 'hotel6',
      name: 'Rose View Hotel',
      location: 'Sylhet',
      color: Colors.red.shade300,
      rating: 4.6,
      pricePerNight: 5500,
      amenities: ['Restaurant', 'WiFi', 'Gym', 'Conference Room'],
    ),
  ];

  static List<BookingItem> bookings = [
    BookingItem(
      id: 'book1',
      type: 'Hotel',
      title: 'Sea Pearl Beach Resort',
      date: DateTime.now().add(const Duration(days: 5)),
      amount: 15000,
      status: 'Confirmed',
    ),
    BookingItem(
      id: 'book2',
      type: 'Bus',
      title: 'Dhaka to Cox\'s Bazar',
      date: DateTime.now().add(const Duration(days: 3)),
      amount: 1200,
      status: 'Pending',
    ),
    BookingItem(
      id: 'book3',
      type: 'Hotel',
      title: 'Grand Sultan Resort',
      date: DateTime.now().add(const Duration(days: 10)),
      amount: 24000,
      status: 'Confirmed',
    ),
  ];

  static List<Map<String, dynamic>> blogPosts = [
    {'title': '10 Must-Visit Places in Bangladesh', 'author': 'Travel Enthusiast', 'content': 'Discover the hidden gems of Bangladesh...', 'color': Colors.blue, 'likes': 156, 'comments': 23},
    {'title': 'Budget Travel Tips for Cox\'s Bazar', 'author': 'Budget Explorer', 'content': 'Save money while enjoying your beach vacation...', 'color': Colors.green, 'likes': 89, 'comments': 12},
    {'title': 'Sundarbans: A Journey into the Wild', 'author': 'Nature Lover', 'content': 'Experience Royal Bengal Tigers in their habitat...', 'color': Colors.orange, 'likes': 234, 'comments': 45},
    {'title': 'Best Time to Visit Sylhet', 'author': 'Tea Garden Expert', 'content': 'Monsoon season makes the tea gardens come alive...', 'color': Colors.purple, 'likes': 167, 'comments': 34},
  ];

  static List<Map<String, dynamic>> journalEntries = [
    {'title': 'Amazing Cox\'s Bazar Trip', 'content': 'Had a wonderful time at the beach. The sunset was breathtaking!', 'color': Colors.blue, 'date': DateTime.now().subtract(const Duration(days: 15))},
    {'title': 'Sylhet Adventure', 'content': 'Tea gardens and rainy weather made the trip perfect.', 'color': Colors.green, 'date': DateTime.now().subtract(const Duration(days: 30))},
    {'title': 'Sundarbans Safari', 'content': 'Saw deer, monkeys, and beautiful birds.', 'color': Colors.orange, 'date': DateTime.now().subtract(const Duration(days: 45))},
  ];

  static List<Message> messages = [
    Message(id: 'msg1', sender: 'Support Team', message: 'Hello! How can we help you today?', time: DateTime.now().subtract(const Duration(hours: 2)), isMe: false),
    Message(id: 'msg2', sender: 'Me', message: 'I need help with my hotel booking', time: DateTime.now().subtract(const Duration(hours: 1, minutes: 45)), isMe: true),
    Message(id: 'msg3', sender: 'Support Team', message: 'Sure! Please share your booking ID', time: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)), isMe: false),
    Message(id: 'msg4', sender: 'Me', message: 'My booking ID is BOOK12345', time: DateTime.now().subtract(const Duration(hours: 1, minutes: 20)), isMe: true),
    Message(id: 'msg5', sender: 'Support Team', message: 'Thank you. Your booking is confirmed for 5 nights at Sea Pearl Resort.', time: DateTime.now().subtract(const Duration(hours: 1, minutes: 10)), isMe: false),
    Message(id: 'msg6', sender: 'Me', message: 'Great! Thank you for your help.', time: DateTime.now().subtract(const Duration(hours: 1)), isMe: true),
  ];

  static Map<String, String> emergencyContacts = {
    'Police': '999',
    'Fire Service': '199',
    'Ambulance': '999',
    'Tourist Police': '01769690673',
    'National Emergency': '999',
  };

  static List<String> divisions = [
    'Dhaka', 'Chittagong', 'Sylhet', 'Rajshahi',
    'Khulna', 'Barisal', 'Rangpur', 'Mymensingh'
  ];

  static Map<String, List<String>> districts = {
    'Dhaka': ['Dhaka', 'Gazipur', 'Narayanganj', 'Tangail', 'Narsingdi'],
    'Chittagong': ['Chittagong', 'Cox\'s Bazar', 'Rangamati', 'Bandarban', 'Khagrachari'],
    'Sylhet': ['Sylhet', 'Moulvibazar', 'Habiganj', 'Sunamganj'],
    'Rajshahi': ['Rajshahi', 'Bogra', 'Natore', 'Pabna', 'Sirajganj'],
    'Khulna': ['Khulna', 'Jessore', 'Satkhira', 'Bagerhat', 'Kushtia'],
    'Barisal': ['Barisal', 'Patuakhali', 'Bhola', 'Pirojpur'],
    'Rangpur': ['Rangpur', 'Dinajpur', 'Gaibandha', 'Kurigram'],
    'Mymensingh': ['Mymensingh', 'Jamalpur', 'Netrokona', 'Sherpur'],
  };

  static List<Map<String, dynamic>> transportOptions = [
    {'type': 'Bus', 'icon': Icons.directions_bus, 'from': 'Dhaka', 'to': 'Cox\'s Bazar', 'price': 1200, 'duration': '10 hours', 'company': 'Green Line', 'color': Colors.blue},
    {'type': 'Bus', 'icon': Icons.directions_bus, 'from': 'Dhaka', 'to': 'Sylhet', 'price': 800, 'duration': '6 hours', 'company': 'Hanif', 'color': Colors.green},
    {'type': 'Train', 'icon': Icons.train, 'from': 'Dhaka', 'to': 'Chittagong', 'price': 450, 'duration': '5 hours', 'company': 'Subarna Express', 'color': Colors.orange},
    {'type': 'Launch', 'icon': Icons.directions_boat, 'from': 'Dhaka', 'to': 'Barisal', 'price': 700, 'duration': '12 hours', 'company': 'MV Sundarban', 'color': Colors.cyan},
    {'type': 'Bus', 'icon': Icons.directions_bus, 'from': 'Dhaka', 'to': 'Rajshahi', 'price': 650, 'duration': '7 hours', 'company': 'Shyamoli', 'color': Colors.purple},
    {'type': 'Train', 'icon': Icons.train, 'from': 'Dhaka', 'to': 'Khulna', 'price': 550, 'duration': '8 hours', 'company': 'Sundarban Express', 'color': Colors.teal},
  ];
}
