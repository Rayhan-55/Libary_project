import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class LibarySignUpPage extends StatefulWidget {
  const LibarySignUpPage({super.key});

  @override
  State<LibarySignUpPage> createState() => _LibarySignUpPageState();
}

class _LibarySignUpPageState extends State<LibarySignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFDF6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          child: Center(
            child: Card(
              elevation: 8,
              shadowColor: const Color(0xffC9BFAF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              color: const Color(0xffF5EFE6),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return constraints.maxWidth > 600
                        ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildForm(context, true),
                        _buildImage(),
                      ],
                    )
                        : Column(
                      children: [
                        _buildImage(),
                        const SizedBox(height: 20),
                        _buildForm(context, false),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context, bool isWide) {
    return SizedBox(
      width: isWide
          ? MediaQuery.of(context).size.width / 2.3
          : MediaQuery.of(context).size.width * 0.85,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Sign Up",
            textAlign: TextAlign.center,
            style: GoogleFonts.raleway(
              color: const Color(0xff3D7068),
              fontWeight: FontWeight.w700,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: 20),
          _buildLabel("Username"),
          _buildInput("Enter your username"),
          const SizedBox(height: 15),
          _buildLabel("Mobile Number or Email"),
          _buildInput("Enter your mobile or email"),
          const SizedBox(height: 15),
          _buildLabel("Password"),
          _buildInput("Enter your password", isPassword: true),
          const SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff3D7068),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 3,
              ),
              child: Text(
                "Sign Up",
                style: GoogleFonts.raleway(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: GoogleFonts.raleway(
          color: const Color(0xff2E4A4E),
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildInput(String hint, {bool isPassword = false}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffE3F2EF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          hintStyle: GoogleFonts.raleway(
            color: const Color(0xff547979),
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Container(
      margin: const EdgeInsets.all(10),
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
        image: const DecorationImage(
          image: AssetImage("assets/book_qutes.webp"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
