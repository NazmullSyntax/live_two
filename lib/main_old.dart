import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const DeshExplorerApp());
}

class DeshExplorerApp extends StatelessWidget {
  const DeshExplorerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DeshExplorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF00A86B),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF00A86B),
          secondary: Color(0xFF1E3A8A),
          tertiary: Color(0xFFFF6B35),
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00A86B),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ==================== MODELS ====================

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

// ==================== MOCK DATA ====================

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

// ==================== SCREENS ====================

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.explore, size: 80, color: Colors.white),
              SizedBox(height: 24),
              Text('DeshExplorer', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 8),
              Text('Discover Bangladesh', style: TextStyle(fontSize: 16, color: Colors.white70)),
              SizedBox(height: 48),
              CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {'title': 'Explore Bangladesh', 'description': 'Discover the hidden gems of Bangladesh', 'icon': Icons.explore, 'color': const Color(0xFF00A86B)},
    {'title': 'Plan Your Trip', 'description': 'Book hotels and tickets easily', 'icon': Icons.travel_explore, 'color': const Color(0xFF1E3A8A)},
    {'title': 'Live Navigation', 'description': 'Get real-time navigation', 'icon': Icons.map, 'color': const Color(0xFFFF6B35)},
    {'title': 'Save Money', 'description': 'Use cost estimator for budgeting', 'icon': Icons.savings, 'color': const Color(0xFF9C27B0)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              final page = _pages[index];
              return Container(
                color: page['color'],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 150, height: 150,
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                      child: Icon(page['icon'], size: 70, color: Colors.white),
                    ),
                    const SizedBox(height: 40),
                    Text(page['title'], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(page['description'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.white70)),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            bottom: 50, left: 20, right: 20,
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(_pages.length, (index) => Container(
                  height: 10, width: _currentPage == index ? 30 : 10, margin: const EdgeInsets.only(right: 5),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: _currentPage == index ? _pages[_currentPage]['color'] : Colors.white),
                ))),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity, height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentPage == _pages.length - 1) {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
                      } else {
                        _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.ease);
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: _pages[_currentPage]['color'], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))),
                    child: Text(_currentPage == _pages.length - 1 ? 'Get Started' : 'Next', style: const TextStyle(fontSize: 16)),
                  ),
                ),
                if (_currentPage != _pages.length - 1)
                  TextButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())), child: const Text('Skip', style: TextStyle(color: Colors.white70))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Center(
                child: Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(color: Theme.of(context).primaryColor, borderRadius: BorderRadius.circular(20)),
                  child: const Icon(Icons.explore, size: 50, color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),
              const Text('Welcome Back!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Sign in to continue exploring Bangladesh', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 32),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)),
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => v == null || v.isEmpty ? 'Enter email' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)),
                      obscureText: true,
                      validator: (v) => v == null || v.isEmpty ? 'Enter password' : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordPage())), child: const Text('Forgot Password?'))),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() => _isLoading = true);
                      await Future.delayed(const Duration(seconds: 1));
                      if (mounted) {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeDashboard()));
                      }
                      setState(() => _isLoading = false);
                    }
                  },
                  child: _isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Sign In', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 16),
              const Row(children: [Expanded(child: Divider()), Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('OR')), Expanded(child: Divider())]),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeDashboard()));
                },
                style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: const [Icon(Icons.g_mobiledata, size: 24), SizedBox(width: 12), Text('Continue with Google')]),
              ),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text("Don't have an account? "),
                TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupPage())), child: const Text('Sign Up')),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
              const SizedBox(height: 20),
              const Text('Create Account', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Sign up to start your journey', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 32),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline)), validator: (v) => v == null || v.isEmpty ? 'Enter name' : null),
                    const SizedBox(height: 16),
                    TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), keyboardType: TextInputType.emailAddress, validator: (v) => v == null || v.isEmpty ? 'Enter email' : null),
                    const SizedBox(height: 16),
                    TextFormField(controller: _passwordController, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)), obscureText: true, validator: (v) => v == null || v.length < 6 ? 'Password must be 6+ chars' : null),
                    const SizedBox(height: 16),
                    TextFormField(controller: _confirmPasswordController, decoration: const InputDecoration(labelText: 'Confirm Password', prefixIcon: Icon(Icons.lock_outline)), obscureText: true, validator: (v) => v != _passwordController.text ? 'Passwords do not match' : null),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() => _isLoading = true);
                      await Future.delayed(const Duration(seconds: 1));
                      if (mounted) {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeDashboard()));
                      }
                      setState(() => _isLoading = false);
                    }
                  },
                  child: _isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Sign Up', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text("Already have an account? "),
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Sign In')),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isSent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password'), backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            const Center(child: Icon(Icons.lock_reset, size: 80, color: Colors.grey)),
            const SizedBox(height: 32),
            const Text('Forgot Password?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Enter your email address and we\'ll send you a link to reset your password', style: TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 32),
            TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : () async {
                  setState(() => _isLoading = true);
                  await Future.delayed(const Duration(seconds: 1));
                  setState(() { _isLoading = false; _isSent = true; });
                },
                child: _isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Send Reset Link'),
              ),
            ),
            if (_isSent) ...[
              const SizedBox(height: 16),
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(8)), child: const Row(children: [Icon(Icons.check_circle, color: Colors.green), SizedBox(width: 12), Expanded(child: Text('Reset link sent to your email!'))])),
            ],
          ],
        ),
      ),
    );
  }
}

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({Key? key}) : super(key: key);

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeContent(),
    const ExplorePage(),
    const FavoritesPage(),
    const LiveChatPage(),
    const UserProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), activeIcon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 200,
          floating: true,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text('DeshExplorer'),
            background: Container(
              decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)])),
              child: const Center(child: Icon(Icons.explore, size: 80, color: Colors.white)),
            ),
          ),
          actions: [
            IconButton(icon: const Icon(Icons.search), onPressed: () => showSearch(context: context, delegate: PlaceSearchDelegate())),
            IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hello, Traveler!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('Where would you like to go today?', style: TextStyle(fontSize: 14, color: Colors.grey)),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () => showSearch(context: context, delegate: PlaceSearchDelegate()),
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)), child: Row(children: [Icon(Icons.search, color: Colors.grey.shade600), const SizedBox(width: 12), Text('Search tourist places...', style: TextStyle(color: Colors.grey.shade600))])),
                ),
                const SizedBox(height: 24),
                const Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['Historical', 'Beach', 'Hill', 'Forest', 'Island', 'Cultural'].map((cat) => Container(
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: [
                          Container(width: 60, height: 60, decoration: BoxDecoration(color: Theme.of(context).primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(30)), child: Icon(_getCategoryIcon(cat), color: Theme.of(context).primaryColor)),
                          const SizedBox(height: 8),
                          Text(cat, style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    )).toList(),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Featured Destinations', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: MockData.touristPlaces.length,
                    itemBuilder: (context, index) => Container(
                      width: 280, margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: MockData.touristPlaces[index].color),
                      child: Stack(
                        children: [
                          Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withOpacity(0.7)]))),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(MockData.touristPlaces[index].name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(MockData.touristPlaces[index].district, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                                const SizedBox(height: 4),
                                Row(children: [const Icon(Icons.star, size: 12, color: Colors.amber), const SizedBox(width: 4), Text('${MockData.touristPlaces[index].rating}', style: const TextStyle(color: Colors.white70, fontSize: 12))]),
                              ]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Popular Places', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 12, mainAxisSpacing: 12),
                  itemCount: 6,
                  itemBuilder: (context, index) => PlaceCard(place: MockData.touristPlaces[index]),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Historical': return Icons.history;
      case 'Beach': return Icons.beach_access;
      case 'Hill': return Icons.terrain;
      case 'Forest': return Icons.park;
      case 'Island': return Icons.landscape;
      default: return Icons.museum;
    }
  }
}

class PlaceSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) => [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];
  @override
  Widget buildLeading(BuildContext context) => IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, ''));
  @override
  Widget buildResults(BuildContext context) => _buildResults();
  @override
  Widget buildSuggestions(BuildContext context) => _buildResults();
  
  Widget _buildResults() {
    final results = MockData.touristPlaces.where((place) => place.name.toLowerCase().contains(query.toLowerCase())).toList();
    return ListView.builder(itemCount: results.length, itemBuilder: (context, index) => ListTile(
      leading: CircleAvatar(backgroundColor: results[index].color, child: const Icon(Icons.place, color: Colors.white)),
      title: Text(results[index].name), subtitle: Text(results[index].district),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TouristPlaceDetails(placeId: results[index].id))),
    ));
  }
}

class PlaceCard extends StatelessWidget {
  final TouristPlace place;
  const PlaceCard({Key? key, required this.place}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TouristPlaceDetails(placeId: place.id))),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 120, width: double.infinity, decoration: BoxDecoration(color: place.color, borderRadius: const BorderRadius.vertical(top: Radius.circular(16))), child: Center(child: Icon(Icons.place, size: 50, color: Colors.white.withOpacity(0.5)))),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(place.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), maxLines: 1),
                const SizedBox(height: 4),
                Row(children: [const Icon(Icons.star, size: 12, color: Colors.amber), const SizedBox(width: 4), Text('${place.rating}', style: const TextStyle(fontSize: 12)), const SizedBox(width: 8), Icon(Icons.location_on, size: 12, color: Colors.grey), const SizedBox(width: 4), Text(place.district, style: const TextStyle(fontSize: 12, color: Colors.grey))]),
                const SizedBox(height: 4),
                Text('Entry: ৳${place.entryFee}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Explore Bangladesh'),
          backgroundColor: Colors.transparent,
          bottom: const TabBar(tabs: [Tab(text: 'Divisions'), Tab(text: 'Transport')]),
        ),
        body: TabBarView(
          children: [
            GridView.builder(padding: const EdgeInsets.all(16), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.8, crossAxisSpacing: 12, mainAxisSpacing: 12), itemCount: MockData.divisions.length, itemBuilder: (context, index) => DivisionCard(division: MockData.divisions[index])),
            ListView.builder(padding: const EdgeInsets.all(16), itemCount: MockData.transportOptions.length, itemBuilder: (context, index) => TransportCard(transport: MockData.transportOptions[index])),
          ],
        ),
      ),
    );
  }
}

class DivisionCard extends StatelessWidget {
  final String division;
  const DivisionCard({Key? key, required this.division}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DivisionPage(division: division))),
        borderRadius: BorderRadius.circular(16),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(_getDivisionIcon(division), size: 48, color: Theme.of(context).primaryColor),
          const SizedBox(height: 12),
          Text(division, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        ]),
      ),
    );
  }

  IconData _getDivisionIcon(String division) {
    switch (division) {
      case 'Dhaka': return Icons.location_city;
      case 'Chittagong': return Icons.terrain;
      case 'Sylhet': return Icons.forest;
      case 'Rajshahi': return Icons.agriculture;
      case 'Khulna': return Icons.park;
      case 'Barisal': return Icons.water;
      default: return Icons.place;
    }
  }
}

class TransportCard extends StatelessWidget {
  final Map<String, dynamic> transport;
  const TransportCard({Key? key, required this.transport}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: transport['color'].withOpacity(0.2), child: Icon(transport['icon'], color: transport['color'])),
        title: Text('${transport['from']} → ${transport['to']}'),
        subtitle: Text('${transport['type']} • ${transport['duration']} • ${transport['company']}'),
        trailing: Text('৳${transport['price']}', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
        onTap: () => _showBookingDialog(context, transport),
      ),
    );
  }
  
  void _showBookingDialog(BuildContext context, Map<String, dynamic> transport) {
    int passengers = 1;
    showDialog(context: context, builder: (context) => StatefulBuilder(builder: (context, setState) {
      return AlertDialog(
        title: Text('Book ${transport['type']} Ticket'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('${transport['from']} to ${transport['to']}'),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Passengers:'), Row(children: [
              IconButton(onPressed: () => setState(() { if (passengers > 1) passengers--; }), icon: const Icon(Icons.remove)),
              Text('$passengers', style: const TextStyle(fontSize: 18)),
              IconButton(onPressed: () => setState(() => passengers++), icon: const Icon(Icons.add)),
            ]),
          ]),
          const SizedBox(height: 16),
          Text('Total: ৳${transport['price'] * passengers}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () {
            Navigator.pop(context);
            showDialog(context: context, builder: (_) => const PaymentSuccessDialog());
          }, child: const Text('Confirm')),
        ],
      );
    }));
  }
}

class DivisionPage extends StatelessWidget {
  final String division;
  const DivisionPage({Key? key, required this.division}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final districts = MockData.districts[division] ?? [];
    return Scaffold(
      appBar: AppBar(title: Text(division), backgroundColor: Colors.transparent),
      body: Column(
        children: [
          Container(height: 120, width: double.infinity, decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)])), child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(division, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 8), const Text('Discover amazing places', style: TextStyle(color: Colors.white70))]))),
          Expanded(
            child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: districts.length, itemBuilder: (context, index) => Card(margin: const EdgeInsets.only(bottom: 16), child: ListTile(title: Text(districts[index]), subtitle: const Text('Tourist places available'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DistrictExplorer(district: districts[index])))))),
          ),
        ],
      ),
    );
  }
}

class DistrictExplorer extends StatelessWidget {
  final String district;
  const DistrictExplorer({Key? key, required this.district}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final places = MockData.touristPlaces.where((p) => p.district == district).toList();
    return Scaffold(
      appBar: AppBar(title: Text(district)),
      body: places.isEmpty ? const Center(child: Text('No tourist places found')) : GridView.builder(padding: const EdgeInsets.all(16), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 12, mainAxisSpacing: 12), itemCount: places.length, itemBuilder: (context, index) => PlaceCard(place: places[index])),
    );
  }
}

class TouristPlaceDetails extends StatefulWidget {
  final String placeId;
  const TouristPlaceDetails({Key? key, required this.placeId}) : super(key: key);

  @override
  State<TouristPlaceDetails> createState() => _TouristPlaceDetailsState();
}

class _TouristPlaceDetailsState extends State<TouristPlaceDetails> {
  late TouristPlace place;
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    place = MockData.touristPlaces.firstWhere((p) => p.id == widget.placeId);
    isFavorite = MockData.currentUser.favorites.contains(widget.placeId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(color: place.color, child: Center(child: Icon(Icons.place, size: 100, color: Colors.white.withOpacity(0.5)))),
              title: Text(place.name, style: const TextStyle(fontSize: 16)),
            ),
            actions: [
              IconButton(icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.red : Colors.white), onPressed: () => setState(() => isFavorite = !isFavorite)),
              IconButton(icon: const Icon(Icons.share), onPressed: () {}),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Theme.of(context).primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Text(place.division, style: TextStyle(color: Theme.of(context).primaryColor))), const SizedBox(width: 8), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.amber.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Text('${place.rating} ★', style: const TextStyle(color: Colors.amber)))]),
                const SizedBox(height: 16),
                Text(place.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(children: [Icon(Icons.location_on, size: 16, color: Colors.grey), const SizedBox(width: 4), Text('${place.district}, ${place.division}', style: const TextStyle(color: Colors.grey))]),
                const SizedBox(height: 16),
                const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(place.description),
                const SizedBox(height: 16),
                const Text('History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(place.history),
                const SizedBox(height: 16),
                const Text('Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                _infoRow('Entry Fee', '৳${place.entryFee}'),
                _infoRow('Opening Hours', place.openingHours),
                _infoRow('Best Time to Visit', 'October to March'),
                const SizedBox(height: 24),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => _showBookingDialog(context), child: const Text('Book Ticket'))),
                const SizedBox(height: 16),
                SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HotelBookingPage())), child: const Text('Book Hotel'))),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(children: [Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)), Expanded(child: Text(value))]));
  
  void _showBookingDialog(BuildContext context) {
    int tickets = 1;
    showDialog(context: context, builder: (context) => StatefulBuilder(builder: (context, setState) {
      return AlertDialog(
        title: Text('Book ${place.name}'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Number of tickets:'), Row(children: [
              IconButton(onPressed: () => setState(() { if (tickets > 1) tickets--; }), icon: const Icon(Icons.remove)),
              Text('$tickets', style: const TextStyle(fontSize: 18)),
              IconButton(onPressed: () => setState(() => tickets++), icon: const Icon(Icons.add)),
            ]),
          ]),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Total:'), Text('৳${place.entryFee * tickets}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ]),
        ]),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')), ElevatedButton(onPressed: () { Navigator.pop(context); showDialog(context: context, builder: (_) => const PaymentSuccessDialog()); }, child: const Text('Confirm Booking'))],
      );
    }));
  }
}

class HotelBookingPage extends StatefulWidget {
  const HotelBookingPage({Key? key}) : super(key: key);

  @override
  State<HotelBookingPage> createState() => _HotelBookingPageState();
}

class _HotelBookingPageState extends State<HotelBookingPage> {
  Hotel? _selectedHotel;
  DateTime? _checkIn;
  DateTime? _checkOut;
  int _rooms = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Hotel'), backgroundColor: Colors.transparent),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: MockData.hotels.length,
              itemBuilder: (context, index) {
                final hotel = MockData.hotels[index];
                final isSelected = _selectedHotel?.id == hotel.id;
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: isSelected ? BorderSide(color: Theme.of(context).primaryColor, width: 2) : BorderSide.none),
                  child: RadioListTile<Hotel>(
                    value: hotel,
                    groupValue: _selectedHotel,
                    onChanged: (value) => setState(() => _selectedHotel = value),
                    title: Text(hotel.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${hotel.location} • ⭐ ${hotel.rating}'),
                      Text('৳${hotel.pricePerNight}/night', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                    ]),
                    secondary: Container(width: 60, height: 60, decoration: BoxDecoration(color: hotel.color, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.hotel, color: Colors.white)),
                  ),
                );
              },
            ),
          ),
          if (_selectedHotel != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)]),
              child: Column(children: [
                Row(children: [
                  Expanded(child: _buildDatePicker('Check-in', _checkIn, (date) => setState(() => _checkIn = date))),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDatePicker('Check-out', _checkOut, (date) => setState(() => _checkOut = date))),
                ]),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Rooms:'),
                  Row(children: [IconButton(onPressed: () { if (_rooms > 1) setState(() => _rooms--); }, icon: const Icon(Icons.remove)), Text('$_rooms'), IconButton(onPressed: () => setState(() => _rooms++), icon: const Icon(Icons.add))]),
                ]),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Total Price:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('৳${_calculateTotalPrice()}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                ]),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _checkIn == null || _checkOut == null ? null : () {
                    showDialog(context: context, builder: (_) => const PaymentSuccessDialog());
                  },
                  child: const Text('Confirm Booking'),
                ),
              ]),
            ),
        ],
      ),
    );
  }

  Widget _buildDatePicker(String label, DateTime? date, Function(DateTime) onSelected) {
    return GestureDetector(
      onTap: () async {
        final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
        if (d != null) onSelected(d);
      },
      child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)), child: Column(children: [Text(label), const SizedBox(height: 4), Text(date != null ? DateFormat('MMM dd').format(date) : 'Select', style: const TextStyle(fontWeight: FontWeight.bold))])),
    );
  }

  int _calculateTotalPrice() {
    if (_selectedHotel == null || _checkIn == null || _checkOut == null) return 0;
    final nights = _checkOut!.difference(_checkIn!).inDays;
    return _selectedHotel!.pricePerNight * nights * _rooms;
  }
}

class PaymentSuccessDialog extends StatelessWidget {
  const PaymentSuccessDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Payment Successful!'),
      content: const Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.check_circle, size: 60, color: Colors.green),
        SizedBox(height: 16),
        Text('Your payment has been processed successfully.'),
        SizedBox(height: 8),
        Text('Booking confirmation sent to your email.', textAlign: TextAlign.center),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
    );
  }
}

class LiveChatPage extends StatefulWidget {
  const LiveChatPage({Key? key}) : super(key: key);

  @override
  State<LiveChatPage> createState() => _LiveChatPageState();
}

class _LiveChatPageState extends State<LiveChatPage> {
  final TextEditingController _messageController = TextEditingController();
  List<Message> _messages = List.from(MockData.messages);
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    setState(() {
      _messages.add(Message(
        id: DateTime.now().toString(),
        sender: 'Me',
        message: _messageController.text.trim(),
        time: DateTime.now(),
        isMe: true,
      ));
      _messageController.clear();
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
    // Auto-reply
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _messages.add(Message(
          id: DateTime.now().toString(),
          sender: 'Support Team',
          message: 'Thank you for your message. Our team will respond shortly.',
          time: DateTime.now(),
          isMe: false,
        ));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Chat Support'), backgroundColor: Colors.transparent),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: msg.isMe ? Theme.of(context).primaryColor : Colors.grey.shade300, borderRadius: BorderRadius.circular(16)),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(msg.message, style: TextStyle(color: msg.isMe ? Colors.white : Colors.black)),
                      const SizedBox(height: 4),
                      Text(DateFormat('hh:mm a').format(msg.time), style: TextStyle(fontSize: 10, color: msg.isMe ? Colors.white70 : Colors.grey.shade600)),
                    ]),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)]),
            child: Row(children: [
              Expanded(child: TextField(controller: _messageController, decoration: InputDecoration(hintText: 'Type a message...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none), filled: true, fillColor: Colors.grey.shade100), textInputAction: TextInputAction.send, onSubmitted: (_) => _sendMessage())),
              const SizedBox(width: 8),
              CircleAvatar(backgroundColor: Theme.of(context).primaryColor, child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _sendMessage)),
            ]),
          ),
        ],
      ),
    );
  }
}

class TravelBlogPage extends StatelessWidget {
  const TravelBlogPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Blog')),
      body: ListView.builder(padding: const EdgeInsets.all(16), itemCount: MockData.blogPosts.length, itemBuilder: (context, index) {
        final blog = MockData.blogPosts[index];
        return Card(margin: const EdgeInsets.only(bottom: 16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(height: 150, width: double.infinity, decoration: BoxDecoration(color: blog['color'], borderRadius: const BorderRadius.vertical(top: Radius.circular(16))), child: Center(child: Icon(Icons.article, size: 60, color: Colors.white.withOpacity(0.5)))),
          Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(blog['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('By ${blog['author']}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 8),
            Text(blog['content'], maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 8),
            Row(children: [Icon(Icons.favorite_border, size: 16), const SizedBox(width: 4), Text('${blog['likes']}'), const SizedBox(width: 16), Icon(Icons.comment, size: 16), const SizedBox(width: 4), Text('${blog['comments']}')]),
          ])),
        ]));
      }),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favorites = MockData.touristPlaces.where((p) => MockData.currentUser.favorites.contains(p.id)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites'), backgroundColor: Colors.transparent),
      body: favorites.isEmpty ? const Center(child: Text('No favorites yet')) : GridView.builder(padding: const EdgeInsets.all(16), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 12, mainAxisSpacing: 12), itemCount: favorites.length, itemBuilder: (context, index) => PlaceCard(place: favorites[index])),
    );
  }
}

class TravelJournal extends StatefulWidget {
  const TravelJournal({Key? key}) : super(key: key);

  @override
  State<TravelJournal> createState() => _TravelJournalState();
}

class _TravelJournalState extends State<TravelJournal> {
  List<Map<String, dynamic>> _entries = List.from(MockData.journalEntries);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Journal')),
      body: _entries.isEmpty 
          ? const Center(child: Text('No journal entries yet')) 
          : ListView.builder(padding: const EdgeInsets.all(16), itemCount: _entries.length, itemBuilder: (context, index) {
              final entry = _entries[index];
              return Card(margin: const EdgeInsets.only(bottom: 16), child: Column(children: [
                Container(height: 120, width: double.infinity, decoration: BoxDecoration(color: entry['color'], borderRadius: const BorderRadius.vertical(top: Radius.circular(16))), child: Center(child: Icon(Icons.book, size: 50, color: Colors.white.withOpacity(0.5)))),
                Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(entry['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(DateFormat('MMM dd, yyyy').format(entry['date']), style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(entry['content']),
                ])),
              ]));
            }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addNewEntry(),
        child: const Icon(Icons.add),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }

  void _addNewEntry() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    showDialog(context: context, builder: (context) => AlertDialog(
      title: const Text('New Journal Entry'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title'), autofocus: true),
        const SizedBox(height: 12),
        TextField(controller: contentController, decoration: const InputDecoration(labelText: 'Content'), maxLines: 3),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(onPressed: () {
          setState(() {
            _entries.insert(0, {
              'title': titleController.text.isEmpty ? 'New Trip' : titleController.text,
              'content': contentController.text.isEmpty ? 'Amazing experience!' : contentController.text,
              'color': MockData.placeColors[DateTime.now().day % MockData.placeColors.length],
              'date': DateTime.now(),
            });
          });
          Navigator.pop(context);
        }, child: const Text('Save')),
      ],
    ));
  }
}

class EmergencyInfo extends StatelessWidget {
  const EmergencyInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Support'), backgroundColor: Colors.red),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(elevation: 4, child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
          const Row(children: [Icon(Icons.emergency, color: Colors.red), SizedBox(width: 8), Text('Emergency Contacts', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))]),
          ...MockData.emergencyContacts.entries.map((entry) => ListTile(
            leading: CircleAvatar(backgroundColor: Colors.red, child: Text(entry.key[0])),
            title: Text(entry.key), subtitle: Text(entry.value),
            trailing: IconButton(icon: const Icon(Icons.call, color: Colors.green), onPressed: () => launchUrl(Uri(scheme: 'tel', path: entry.value))),
          )),
        ]))),
        const SizedBox(height: 16),
        Card(elevation: 4, child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
          const Text('Safety Tips', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ...['Travel in groups', 'Keep emergency cash', 'Keep phone charged', 'Share location with family', 'Carry first aid kit'].map((tip) => Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(children: [const Icon(Icons.check_circle, color: Colors.green), const SizedBox(width: 12), Expanded(child: Text(tip))]))),
        ]))),
      ]),
    );
  }
}

class UserProfile extends StatelessWidget {
  const UserProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(expandedHeight: 200, pinned: true, flexibleSpace: FlexibleSpaceBar(background: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)])), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [CircleAvatar(radius: 50, backgroundColor: Colors.white, child: Text(user.name[0].toUpperCase(), style: const TextStyle(fontSize: 40))), const SizedBox(height: 12), Text(user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 4), Text(user.email, style: const TextStyle(color: Colors.white70))])))),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
          Row(children: [Expanded(child: _statCard('Trips', '12', Icons.travel_explore, Colors.blue)), const SizedBox(width: 12), Expanded(child: _statCard('Bookings', '8', Icons.book_online, Colors.green)), const SizedBox(width: 12), Expanded(child: _statCard('Favorites', '24', Icons.favorite, Colors.red))]),
          const SizedBox(height: 24),
          const Text('Account Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          _menuItem(Icons.bookmark_border, 'My Bookings', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingHistoryPage()))),
          _menuItem(Icons.favorite_border, 'Favorites', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesPage()))),
          _menuItem(Icons.book, 'Travel Journal', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TravelJournal()))),
          _menuItem(Icons.article, 'Travel Blog', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TravelBlogPage()))),
          _menuItem(Icons.emergency, 'Emergency Info', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyInfo()))),
          _menuItem(Icons.hotel, 'Hotel Booking', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HotelBookingPage()))),
          _menuItem(Icons.settings, 'Settings', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()))),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (route) => false), style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('Logout')),
        ]))),
      ]),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) => Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(children: [Icon(icon, color: color, size: 32), const SizedBox(height: 8), Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey))])));
  Widget _menuItem(IconData icon, String title, VoidCallback onTap) => ListTile(leading: Icon(icon), title: Text(title), trailing: const Icon(Icons.chevron_right), onTap: onTap);
}

class BookingHistoryPage extends StatelessWidget {
  const BookingHistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: ListView.builder(padding: const EdgeInsets.all(16), itemCount: MockData.bookings.length, itemBuilder: (context, index) {
        final booking = MockData.bookings[index];
        return Card(margin: const EdgeInsets.only(bottom: 16), child: ListTile(
          title: Text(booking.title),
          subtitle: Text('${booking.type} • ${DateFormat('MMM dd, yyyy').format(booking.date)}'),
          trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('৳${booking.amount}', style: const TextStyle(fontWeight: FontWeight.bold)),
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), margin: const EdgeInsets.only(top: 4), decoration: BoxDecoration(color: booking.status == 'Confirmed' ? Colors.green : Colors.orange, borderRadius: BorderRadius.circular(8)), child: Text(booking.status, style: const TextStyle(color: Colors.white, fontSize: 10))),
          ]),
        ));
      }),
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _offlineMode = true;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(children: [
        _section('Appearance', [SwitchListTile(title: const Text('Dark Mode'), value: false, onChanged: (v) {}, secondary: const Icon(Icons.dark_mode))]),
        _section('Language', [ListTile(title: const Text('App Language'), subtitle: Text(_language), leading: const Icon(Icons.language), trailing: DropdownButton(value: _language, items: const [DropdownMenuItem(value: 'English', child: Text('English')), DropdownMenuItem(value: 'Bangla', child: Text('বাংলা'))], onChanged: (v) => setState(() => _language = v!)))]),
        _section('Preferences', [SwitchListTile(title: const Text('Push Notifications'), value: _notifications, onChanged: (v) => setState(() => _notifications = v), secondary: const Icon(Icons.notifications)), SwitchListTile(title: const Text('Offline Mode'), value: _offlineMode, onChanged: (v) => setState(() => _offlineMode = v), secondary: const Icon(Icons.offline_bolt))]),
        _section('About', [ListTile(title: const Text('Privacy Policy'), leading: const Icon(Icons.privacy_tip), onTap: () => _showDialog('Privacy Policy', 'Your privacy is important to us. We collect necessary information to provide our services.')), ListTile(title: const Text('Terms of Service'), leading: const Icon(Icons.description), onTap: () => _showDialog('Terms of Service', 'By using DeshExplorer, you agree to our terms of service.')), ListTile(title: const Text('Version'), subtitle: const Text('1.0.0'), leading: const Icon(Icons.info))]),
      ]),
    );
  }

  Widget _section(String title, List<Widget> children) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 8), child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey))), Card(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: Column(children: children))]);
  
  void _showDialog(String title, String content) {
    showDialog(context: context, builder: (context) => AlertDialog(title: Text(title), content: Text(content), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))]));
  }
}