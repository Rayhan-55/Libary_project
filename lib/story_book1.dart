import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class StoryBook1 extends StatefulWidget {
  const StoryBook1({super.key});

  @override
  State<StoryBook1> createState() => _StoryBook1State();
}

class _StoryBook1State extends State<StoryBook1> {
  final GlobalKey<SfPdfViewerState> PDFviewer = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      appBar: AppBar(
        backgroundColor: const Color(0xff00796B),
        title: Text(
          "The Theory of Everything",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Clickable Book Cover
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => Scaffold(
                      appBar: AppBar(
                        title: const Text("Read Book"),
                        backgroundColor: const Color(0xff00796B),
                      ),
                      body: SfPdfViewer.network(
                        "https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf",
                        key: PDFviewer,
                      ),
                    ),
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/history.png",
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Book Title
            Text(
              "The Theory of Everything",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: const Color(0xff004D40),
              ),
            ),
            const SizedBox(height: 12),

            // Short Description
            Text(
              "‘The Theory of Everything’ is a captivating exploration of the universe, time, and existence — based on Stephen Hawking’s remarkable ideas. "
                  "This story takes readers on a journey through space, love, and the boundless power of human curiosity.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),

      // Floating Buttons
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Order Now Button
          FloatingActionButton.extended(
            heroTag: "order_btn",
            backgroundColor: const Color(0xffFF0066),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Order Placed!"),
                  content: const Text(
                      "Your order for 'The Theory of Everything' has been received."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("OK"),
                    ),
                  ],
                ),
              );
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            label: Row(
              children: const [
                Icon(Icons.shopping_cart, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  "Order Now",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),

          // Read Now Button
          FloatingActionButton.extended(
            heroTag: "read_btn",
            backgroundColor: const Color(0xff00796B),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => Scaffold(
                    appBar: AppBar(
                      title: const Text("Read Book"),
                      backgroundColor: const Color(0xff00796B),
                    ),
                    body: SfPdfViewer.network(
                      "https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf",
                      key: PDFviewer,
                    ),
                  ),
                ),
              );
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            label: Row(
              children: const [
                Icon(Icons.book, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  "Read Now",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
