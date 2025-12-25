import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:libary_project/libary_login_page.dart';
import 'package:libary_project/story_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xffE0F2F1),
        elevation: 0,
        title: Text(
          "Rayhan Library",
          style: GoogleFonts.raleway(
            color: const Color(0xff004D40),
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
      ),

      // ✅ Drawer
      drawer: Drawer(
        backgroundColor: const Color(0xffE0F2F1),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xff004D40)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                        "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Asfy Rayhan",
                    style: GoogleFonts.raleway(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "rayhanlibary@example.com",
                    style: GoogleFonts.raleway(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Color(0xff004D40)),
              title: Text("Home", style: GoogleFonts.raleway(fontSize: 16)),
              onTap: () {},
            ),
            ListTile(
              leading:
              const Icon(Icons.category_outlined, color: Color(0xff004D40)),
              title:
              Text("Categories", style: GoogleFonts.raleway(fontSize: 16)),
              onTap: () {},
            ),
            ListTile(
              leading:
              const Icon(Icons.favorite_border, color: Color(0xff004D40)),
              title:
              Text("Favorites", style: GoogleFonts.raleway(fontSize: 16)),
              onTap: () {},
            ),
            ListTile(
              leading:
              const Icon(Icons.settings_outlined, color: Color(0xff004D40)),
              title:
              Text("Settings", style: GoogleFonts.raleway(fontSize: 16)),
              onTap: () {},
            ),
            const Divider(thickness: 1),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: Text(
                "Logout",
                style: GoogleFonts.raleway(
                  fontSize: 16,
                  color: Colors.redAccent,
                ),
              ),
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const LibaryLoginPage()));
              },
            ),
          ],
        ),
      ),

      // ✅ Body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Category Section (Using Row + Column + GestureDetector)
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildCategory("Story", "assets/story.png", () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => StoryPage(),));
                        print("Story clicked");
                      }),
                      _buildCategory("Science Fiction", "assets/sifi.png", () {
                        print("Science Fiction clicked");
                      }),
                      _buildCategory("Horror", "assets/horror.png", () {
                        print("Horror clicked");
                      }),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildCategory("History", "assets/history.png", () {

                        print("History clicked");
                      }),
                      _buildCategory("Islamic Corner", "assets/islamic.png", () {
                        print("Islamic Corner clicked");
                      }),
                      _buildCategory("Novel", "assets/novel.png", () {
                        print("Novel clicked");
                      }),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // --- New Arrival ---
              _sectionTitle("New Arrival", "See All >"),
              const SizedBox(height: 10),
              Container(
                height: MediaQuery.of(context).size.height / 2.4,
                decoration: BoxDecoration(
                  color: const Color(0xffE0F7FA),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: CarouselSlider(
                  items: [
                    _carouselImage(
                        "https://typebooks.ca/cdn/shop/files/m_-_2024-10-18T143043.417_600x.jpg?v=1729276245"),
                    _carouselImage(
                        "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1722587059i/211004123.jpg"),
                    _carouselImage(
                        "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1737481493i/221644690.jpg"),
                    _carouselImage(
                        "https://target.scene7.com/is/image/Target/GUEST_5e46985c-ea13-4327-8868-fea26e886a99"),
                  ],
                  options: CarouselOptions(
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: .8,
                    autoPlayAnimationDuration:
                    const Duration(milliseconds: 900),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // --- Popular Now ---
              _sectionTitle("Popular Now", "See All >"),
              const SizedBox(height: 10),
              SizedBox(
                height: 160,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    const SizedBox(width: 20),
                    _popularBook(
                        "https://typebooks.ca/cdn/shop/files/m_-_2024-10-18T143043.417_600x.jpg?v=1729276245"),
                    _popularBook(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSto_oh_7GAclMpwjFn_EA0MPW2KWszLwGPIA&s"),
                    _popularBook(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSto_oh_7GAclMpwjFn_EA0MPW2KWszLwGPIA&s"),
                    const SizedBox(width: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ Updated Category Widget with GestureDetector
  Widget _buildCategory(String title, String assetPath, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.teal.withOpacity(0.15),
              blurRadius: 6,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(assetPath, height: 70, width: 70, fit: BoxFit.cover),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.raleway(
                color: const Color(0xff004D40),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Section Title Widget ---
  Widget _sectionTitle(String title, String actionText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.raleway(
              color: const Color(0xff263238),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            actionText,
            style: GoogleFonts.raleway(
              color: const Color(0xff00796B),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // --- Carousel Image Widget ---
  Widget _carouselImage(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(url, fit: BoxFit.cover, width: double.infinity),
    );
  }

  // --- Popular Book Card ---
  Widget _popularBook(String imageUrl) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.network(
          imageUrl,
          width: 120,
          height: 160,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
