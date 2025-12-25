import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:libary_project/story_book1.dart';

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      appBar: AppBar(
        title: Text(
          "Story Collection",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xff00796B),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildRow([
              _buildCategory("The Theory of Everything", "assets/history.png", () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => StoryBook1(),));
                print("The Theory of Everything clicked");
              }),
              _buildCategory("Money Heist", "assets/islamic.png", () {
                print("Money Heist clicked");
              }),
            ]),
            const SizedBox(height: 16),
            _buildRow([
              _buildCategory("Pride and Prejudice", "assets/novel.png", () {
                print("Pride and Prejudice clicked");
              }),
              _buildCategory("The Little Prince", "assets/story.png", () {
                print("The Little Prince clicked");
              }),
            ]),
            const SizedBox(height: 16),
            _buildRow([
              _buildCategory("Alice in Wonderland", "assets/sifi.png", () {
                print("Alice in Wonderland clicked");
              }),
              _buildCategory("The Alchemist", "assets/horror.png", () {
                print("The Alchemist clicked");
              }),
            ]),
            const SizedBox(height: 30),
            Text(
              "End of Story List 📚",
              style: GoogleFonts.poppins(
                color: Colors.grey[700],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // A reusable row builder to make layout cleaner
  Widget _buildRow(List<Widget> children) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: children,
    );
  }

  // Each book container
  Widget _buildCategory(String title, String assetPath, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        height: 190,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                assetPath,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                color: const Color(0xff004D40),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
