import 'package:flutter/material.dart';

void main() => runApp(SmartHotelApp());

class SmartHotelApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HotelBookingScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HotelBookingScreen extends StatefulWidget {
  @override
  State<HotelBookingScreen> createState() => _HotelBookingScreenState();
}

class _HotelBookingScreenState extends State<HotelBookingScreen>
    with TickerProviderStateMixin {
  bool expanded = false;
  int selectedTab = 0; // 0: Offers, 1: Guest Reviews
  double price = 1;
  double animatedProgress = 0;
  final TextEditingController priceController = TextEditingController(
    text: '1',
  );

  @override
  void initState() {
    super.initState();
    animatedProgress = price / 10000;
  }

  void updateProgress(double newPrice) {
    final newProgress = (newPrice / 10000).clamp(0.0, 1.0);
    setState(() {
      price = newPrice;
      animatedProgress = newProgress;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Text(
          'Smart Hotel Booking',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Hotel Card Expansion
          GestureDetector(
            onTap: () => setState(() => expanded = !expanded),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: double.infinity,
              height: expanded ? 260 : 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(expanded ? 16 : 32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Hotel Image
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(expanded ? 16 : 32),
                    ),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
                      height: expanded ? 120 : 80,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 400),
                      child: expanded
                          ? Padding(
                              key: ValueKey('expanded'),
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TweenAnimationBuilder<double>(
                                    tween: Tween<double>(begin: 0, end: 1),
                                    duration: Duration(milliseconds: 400),
                                    builder: (context, value, child) => Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 20 * (1 - value)),
                                        child: child,
                                      ),
                                    ),
                                    child: Text(
                                      "Grand Hyatt Manila",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  TweenAnimationBuilder<double>(
                                    tween: Tween<double>(begin: 0, end: 1),
                                    duration: Duration(milliseconds: 600),
                                    builder: (context, value, child) => Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 20 * (1 - value)),
                                        child: child,
                                      ),
                                    ),
                                    child: Text(
                                      "Deluxe King Room",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  TweenAnimationBuilder<double>(
                                    tween: Tween<double>(begin: 0, end: 1),
                                    duration: Duration(milliseconds: 800),
                                    builder: (context, value, child) => Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 20 * (1 - value)),
                                        child: child,
                                      ),
                                    ),
                                    child: Text(
                                      "Deluxe King Room, a to din | Ansor",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Padding(
                              key: ValueKey('collapsed'),
                              padding: const EdgeInsets.all(16.0),
                              child: Center(
                                child: Text(
                                  "Tap to expand for details",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),

          // Tabs
          Container(
            decoration: BoxDecoration(
              color: Color(0xFFEFF1F5),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                _TabButton(
                  label: "Offers",
                  selected: selectedTab == 0,
                  onTap: () => setState(() => selectedTab = 0),
                ),
                _TabButton(
                  label: "Guest Reviews",
                  selected: selectedTab == 1,
                  onTap: () => setState(() => selectedTab = 1),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),

          // Tab Content with Fade
          AnimatedSwitcher(
            duration: Duration(milliseconds: 400),
            child: selectedTab == 0
                ? _OffersBanner(key: ValueKey(0))
                : _GuestReviewsSection(key: ValueKey(1)),
          ),
          SizedBox(height: 20),

          // Price Range
          Text("Price Range:", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 0,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.arrow_forward_ios, size: 18),
                      onPressed: () {
                        final val =
                            double.tryParse(priceController.text) ?? price;
                        updateProgress(val);
                      },
                    ),
                  ),
                  onSubmitted: (val) {
                    final v = double.tryParse(val) ?? price;
                    updateProgress(v);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text("\$1", style: TextStyle(color: Colors.grey)),
              Expanded(
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: animatedProgress),
                  duration: Duration(milliseconds: 400),
                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      value: value,
                      minHeight: 8,
                      backgroundColor: Colors.grey[300],
                      color: Colors.blue,
                    );
                  },
                ),
              ),
              Text("\$10k", style: TextStyle(color: Colors.grey)),
            ],
          ),
          SizedBox(height: 20),

          // Book Now Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: Text("Book Now", style: TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "Bookings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// Tab Button Widget
class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          margin: EdgeInsets.all(4),
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? Colors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Offers Banner Widget
class _OffersBanner extends StatelessWidget {
  const _OffersBanner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey("offers"),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
          ),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3),
            BlendMode.darken,
          ),
        ),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Text(
          "20% off this weekend!\nBook now and save big on your stay.",
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [Shadow(blurRadius: 4, color: Colors.black45)],
          ),
        ),
      ),
    );
  }
}

// Guest Reviews Section Widget
class _GuestReviewsSection extends StatelessWidget {
  const _GuestReviewsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey("reviews"),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ReviewItem(
            name: "John D.",
            review: "Amazing stay, highly recommend the spa!",
            stars: 5,
          ),
          SizedBox(height: 12),
          _ReviewItem(
            name: "Sarah K.",
            review: "Great service, room was very clean.",
            stars: 4,
          ),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  final String name;
  final String review;
  final int stars;

  const _ReviewItem({
    required this.name,
    required this.review,
    required this.stars,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(width: 8),
          Row(
            children: List.generate(
              5,
              (i) => Icon(
                Icons.star,
                color: i < stars ? Colors.green : Colors.grey[300],
                size: 16,
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(review, style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
