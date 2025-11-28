import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> popularServices = [
      {
        'name': 'Expert Plumbing',
        'price': '\$45',
        'type': 'Plumber',
        'typeColor': Colors.orange,
        'rating': 4.5,
        'reviews': 120,
        'avatar': 'assets/images/kontraktor2.webp',
      },
      {
        'name': 'Electrical Services',
        'price': '\$40/day',
        'type': 'Electrocution',
        'typeColor': Colors.orange,
        'rating': 4.9,
        'reviews': 210,
        'avatar': 'assets/images/kontraktor3.webp',
      },
      {
        'name': 'Deep Home Cleaning',
        'price': '\$55/session',
        'type': 'Cleaner',
        'typeColor': Colors.orange,
        'rating': 4.5,
        'reviews': 120,
        'avatar': 'assets/images/kontraktor4.webp',
      },
      {
        'name': 'Furniture Painting',
        'price': '\$35/day',
        'type': 'Painter',
        'typeColor': Colors.orange,
        'rating': 4.7,
        'reviews': 165,
        'avatar': 'assets/images/kontraktor5.webp',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: AssetImage(
                        'assets/images/kontraktor.webp',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Hello 👋', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                        Text('Alex Carter', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Spacer(),
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
                          ),
                          padding: EdgeInsets.all(6),
                          child: Icon(Icons.notifications_none, size: 26),
                        ),
                        Positioned(
                          top: 2,
                          right: 2,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Center(
                              child: Text('2', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search for any service...',
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                style: TextStyle(fontSize: 15),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.search, color: Colors.black54),
                              padding: EdgeInsets.all(8),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
                      ),
                      child: Icon(Icons.tune, color: Colors.black),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  height: 110,
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/images/background1.png',
                          height: 110,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        height: 110,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.blue.withOpacity(0.25),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        top: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Save 25% Today!',
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Exclusive discounts on home service',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 0),
                                elevation: 0,
                              ),
                              child: Text('Book Now', style: TextStyle(color: Colors.blue)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Most Booked Services
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Most Booked Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('View all'),
                  ],
                ),
                const SizedBox(height: 16),
                // Grid icon dan label di bawah masing-masing icon
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _serviceIconWithLabel(Icons.plumbing, 'Plumber'),
                    _serviceIconWithLabel(Icons.electrical_services, 'Electrician'),
                    _serviceIconWithLabel(Icons.handyman, 'Carpenter'),
                    _serviceIconWithLabel(Icons.format_paint, 'Painter'),
                    _serviceIconWithLabel(Icons.construction, 'Mason'),
                    _serviceIconWithLabel(Icons.build, 'Welder'),
                    _serviceIconWithLabel(Icons.roofing, 'Roofer'),
                    _serviceIconWithLabel(Icons.more_horiz, 'More'),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Popular Near You', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('View all', style: TextStyle(color: Colors.blue)),
                  ],
                ),
                const SizedBox(height: 16),
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: popularServices.length,
                  separatorBuilder: (_, __) => SizedBox(height: 16),
                  itemBuilder: (context, index) => _popularCard(popularServices[index]),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _serviceIcon(IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, spreadRadius: 0.5)],
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Center(
        child: CircleAvatar(
          backgroundColor: Colors.blue[50],
          child: Icon(icon, color: Colors.blue, size: 28),
          radius: 19,
        ),
      ),
    );
  }

  Widget _serviceIconWithLabel(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, spreadRadius: 0.5)],
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Center(
            child: CircleAvatar(
              backgroundColor: Colors.blue[50],
              child: Icon(icon, color: Colors.blue, size: 28),
              radius: 19,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _serviceLabel(String label) {
    return Expanded(
      child: Center(
        child: Text(
          label,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _popularCard(Map<String, dynamic> data) {
    String price = data['price'];
    TextSpan priceSpan;
    if (price.contains('/day')) {
      final parts = price.split('/day');
      priceSpan = TextSpan(
        children: [
          TextSpan(
            text: parts[0],
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: '/day',
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ],
      );
    } else if (price.contains('/session')) {
      final parts = price.split('/session');
      priceSpan = TextSpan(
        children: [
          TextSpan(
            text: parts[0],
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: '/session',
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ],
      );
    } else {
      priceSpan = TextSpan(
        text: price,
        style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(data['avatar']),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.check_circle, color: Colors.green, size: 18),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data['name'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    RichText(text: priceSpan),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text('${data['rating']}', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(width: 4),
                        Text('(${data['reviews']} reviews)', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: data['typeColor'],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(data['type'], style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.person_outline, color: Colors.black),
                  label: Text('View Profile', style: TextStyle(color: Colors.black)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.calendar_today, color: Colors.white),
                  label: Text('Book Now', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
