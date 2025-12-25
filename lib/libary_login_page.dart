import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:libary_project/home_page.dart';
import 'package:libary_project/libary_sign_up_page.dart';
class LibaryLoginPage extends StatefulWidget {
  const LibaryLoginPage({super.key});

  @override
  State<LibaryLoginPage> createState() => _LibaryLoginPageState();
}

class _LibaryLoginPageState extends State<LibaryLoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff86B0BD),
      body:SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            // ---------- Header Container ----------
            Container(
              height: MediaQuery.of(context).size.height / 2.8,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(200),
                  bottomRight: Radius.circular(200),
                ),
                color: Color(0xffE8DED1), // warm bookish tone
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Rayhan",
                        style: GoogleFonts.raleway(
                          color: Color(0xff3D7068),
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "Library",
                        style: GoogleFonts.raleway(
                          color: Color(0xffC87A50),
                          fontWeight: FontWeight.w600,
                          fontSize: 26,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "\"Books are a uniquely portable magic.\"\n~ Stephen King",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.raleway(
                      color: Color(0xff3D7068),
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ---------- Login Card ----------
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              shadowColor: const Color(0xffC9BFAF),
              child: Container(
                padding: const EdgeInsets.all(20),
                height: MediaQuery.of(context).size.height / 2.1,
                width: MediaQuery.of(context).size.width / 1.3,
                decoration: BoxDecoration(
                  color: const Color(0xffF5EFE6),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "Log In",
                        style: GoogleFonts.raleway(
                          color: const Color(0xff2E4A4E),
                          fontWeight: FontWeight.w700,
                          fontSize: 26,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Username or Email",
                      style: GoogleFonts.raleway(
                        color: const Color(0xff2E4A4E),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffE3F2EF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Enter username or email",
                          border: InputBorder.none,
                          contentPadding:
                          const EdgeInsets.symmetric(horizontal: 10),
                          hintStyle: GoogleFonts.raleway(
                            color: const Color(0xff547979),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Password",
                      style: GoogleFonts.raleway(
                        color: const Color(0xff2E4A4E),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffE3F2EF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "Enter password",
                          border: InputBorder.none,
                          contentPadding:
                          const EdgeInsets.symmetric(horizontal: 10),
                          hintStyle: GoogleFonts.raleway(
                            color: const Color(0xff547979),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder:(context) => HomePage(),));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff3D7068),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 3,
                        ),
                        child: Text(
                          "Log In",
                          style: GoogleFonts.raleway(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "Forgot Password?",
                            style: GoogleFonts.raleway(
                              color: const Color(0xffC87A50),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(builder:(context) => LibarySignUpPage(),));
                          },
                          child: Text(
                            "Sign Up",
                            style: GoogleFonts.raleway(
                              color: const Color(0xffC87A50),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ) ,

    );
  }
}
