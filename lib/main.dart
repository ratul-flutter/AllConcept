
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
/* ================== APP ROOT ================= */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
/* =========================== HOME ACTIVITY 1 ================================= */
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;

    return Scaffold(

      // ================= APP BAR =================
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Delete Icon Button Click")),
            );
          },
          icon: const Icon(Icons.delete),
          color: Colors.white,
        ),

        title: const Text(
          "Hospital Management",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,

        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notification Click")),
              );
            },
            icon: const Icon(Icons.notification_add),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Share Click")),
              );
            },
            icon: const Icon(Icons.share),
            color: Colors.green,
          ),
        ],
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ================= HEADER =================
              Text("Welcome Doctor",
                style: TextStyle(
                  fontSize: w * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text("Choose Your Department",
                style: TextStyle(
                  fontSize: w * 0.05,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 25),

              // ================= DEPARTMENT SECTION =================
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [

                    // Cardiology
                    Container(
                      height: h * 0.15,
                      width: w * 0.22,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: const LinearGradient(
                          colors: [Colors.pink, Colors.purple],
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(2, 5),
                          ),
                        ],
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite, color: Colors.white, size: 35),
                          SizedBox(height: 5),
                          Text("Cardiology",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              )),
                        ],
                      ),
                    ),

                    SizedBox(width: w * 0.02),

                    // Neurology
                    Container(
                      height: h * 0.15,
                      width: w * 0.22,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: const LinearGradient(
                          colors: [Colors.green, Colors.teal],
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.psychology,
                              color: Colors.white, size: 35),
                          SizedBox(height: 5),
                          Text("Neurology",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),

                    SizedBox(width: w * 0.02),

                    // Gynecology
                    Container(
                      height: h * 0.15,
                      width: w * 0.22,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: const LinearGradient(
                          colors: [Colors.orange, Colors.deepOrange],
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.medical_services,
                              color: Colors.white, size: 35),
                          SizedBox(height: 5),
                          Text("Gynecology",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ================= COUNTRIES =================
              SizedBox(height: h * 0.04), // ✅ FIX: was 0.08

              Text(
                "Available Countries",
                style: TextStyle(
                  fontSize: w * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: h * 0.02),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    Chip(label: Text("Bangladesh")),
                    SizedBox(width: 10),
                    Chip(label: Text("India")),
                    SizedBox(width: 10),
                    Chip(label: Text("Australia")),
                    SizedBox(width: 10),
                    Chip(label: Text("China")),
                    SizedBox(width: 10),
                    Chip(label: Text("Nepal")),
                    SizedBox(width: 10),
                    Chip(label: Text("Japan")),
                    SizedBox(width: 10),
                    Chip(label: Text("Canada")),
                  ],
                ),
              ),
              SizedBox(height: h * 0.04),

              Text(
                "Best Hospitals Name ",
                style: TextStyle(
                  fontSize: w * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: h * 0.04),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children:  [

                    Chip(label: Text("Dhaka Medical")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("Square Hospital")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("United Hospital")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("Apollo Hospital")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("Labaid Hospital")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("Ibn Sina")),
                    SizedBox(height: h * 0.03,),

                    Chip(label: Text("Popular Hospital")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("BIRDEM")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("Evercare")),
                    SizedBox(height: h * 0.03),

                    Chip(label: Text("National Heart Foundation")),

                  ],
                ),
              ),
              // ================= CITIES =================
              SizedBox(height: h * 0.04),

              Text("Top Cities",
                style: TextStyle(
                  fontSize: w * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: h * 0.02),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    Chip(label: Text("Dhaka")),
                    SizedBox(width: 10),
                    Chip(label: Text("Chattogram")),
                    SizedBox(width: 10),
                    Chip(label: Text("Sylhet")),
                    SizedBox(width: 10),
                    Chip(label: Text("Khulna")),
                    SizedBox(width: 10),
                    Chip(label: Text("Rajshahi")),
                    SizedBox(width: 10),
                    Chip(label: Text("Barishal")),
                  ],
                ),
              ),

              // ================= JOBS =================
              SizedBox(height: h * 0.04),

              Text("Popular Jobs",
                style: TextStyle(
                  fontSize: w * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: h * 0.02), // ❌ FIX: was h*0.8 (BIG BUG)

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    Chip(label: Text("Software Engineer")),
                    SizedBox(width: 10),
                    Chip(label: Text("Web Developer")),
                    SizedBox(width: 10),
                    Chip(label: Text("Flutter Developer")),
                    SizedBox(width: 10),
                    Chip(label: Text("UI UX Designer")),
                  ],
                ),
              ),

              // ================= COUNTRY LIST =================
              SizedBox(height: h * 0.04),

              Text("Asian Countries",
                style: TextStyle(
                  fontSize: w * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Chip(label: Text("Bangladesh")), SizedBox(height: h * 0.03,),
                    Chip(label: Text("India")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Pakistan")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("China")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Japan")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("South Korea")), SizedBox(height: h * 0.03,),
                    Chip(label: Text("North Korea")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Nepal")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Bhutan")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Sri Lanka")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Maldives")), SizedBox(height: h * 0.03,),
                    Chip(label: Text("Thailand")), SizedBox(height: h * 0.03,),
                    Chip(label: Text("Malaysia")), SizedBox(height: h * 0.03,),
                    Chip(label: Text("Singapore")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Indonesia")), SizedBox(height: h * 0.03,),
                    Chip(label: Text("Philippines")), SizedBox(height: h * 0.03,),
                    Chip(label: Text("Vietnam")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Myanmar")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Afghanistan")),  SizedBox(height: h * 0.03,),
                    Chip(label: Text("Saudi Arabia")),  SizedBox(height: h * 0.03,),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // ================= BUTTON =================
              OutlinedButton(

                onPressed: () { Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const SecondPage(),),
                );
                },
                child: Text("Go Activity 2", style: TextStyle(fontSize: w * 0.04,
                    color: Colors.purple,
                    fontWeight: FontWeight.bold)),
              ),

              // ================= FIX: SAFE BOTTOM SPACE =================
              SizedBox(height: h * 0.05),
            ],
          ),
        ),
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar:  BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.camera),
            label: "Camera",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}

/* =============================== ACTIVITY 2 (button, column, row, gradient, container) ================================ */
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Travel Explorer"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            SizedBox(height: h * 0.02),

            // Welcome Text (Hero section)
            Text(
              "Where do you want to go?",
              style: TextStyle(
                color: Colors.teal,
                fontSize: w * 0.05,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: h * 0.02),

            // Action Buttons Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                    ),
                    child: const Text("Back"),
                  ),

                  SizedBox(width: w * 0.05),

                  GestureDetector(
                    onDoubleTap: () => Navigator.pop(context),
                    child: Text(
                      "Quick Exit",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),

                  SizedBox(width: w * 0.05),

                  OutlinedButton(
                    onPressed: () {},
                    child: const Text("Explore More"),
                  ),
                ],
              ),
            ),

            SizedBox(height: h * 0.03),

            // Popular Destinations (Division replace → Cities)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: const [
                  Text("Kishoreganj Polytechnic Institute ->", style: TextStyle(fontSize: 22)),
                  SizedBox(width: 20),
                  Text("Dhaka polytechnic institute ->", style: TextStyle(fontSize: 22)),
                  SizedBox(width: 20),
                  Text("Cox's Bazar polytechnic institute ->", style: TextStyle(fontSize: 22)),
                  SizedBox(width: 20),
                  Text("Sylhet polytechnic institute ->", style: TextStyle(fontSize: 22)),
                  SizedBox(width: 20),
                  Text("Graphic arts institute ->", style: TextStyle(fontSize: 22)),
                  SizedBox(width: 20),
                  Text("khulna polytechnic institute ->", style: TextStyle(fontSize: 22)),
                ],
              ),
            ),

            SizedBox(height: h * 0.02),

            // Featured Travel Package Card
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  Container(
                    height: h * 0.16,
                    width: w * 0.7,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [Colors.teal, Colors.green],
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      "Premium Bangladesh Tour Package",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: w * 0.045,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: h * 0.025),

            // Offer Card (Hotel/Deal)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  Container(
                    height: h * 0.18,
                    width: w * 0.65,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [Colors.orange, Colors.deepOrange],
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 5,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      "Hotel Deal: Cox's Bazar Beach View",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: w * 0.045,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: h * 0.025),

            // Navigation Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ThirdPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent,
              ),
              child: const Text("Change Screen"),
            ),

            SizedBox(height: h * 0.03),

            // Travel Categories (Department → Categories)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: const [
                  Text("Flights"),
                  SizedBox(width: 15),
                  Text("Hotels"),
                  SizedBox(width: 15),
                  Text("Resorts"),
                  SizedBox(width: 15),
                  Text("Tours"),
                  SizedBox(width: 15),
                  Text("Transport"),
                  SizedBox(width: 15),
                  Text("Visa"),
                ],
              ),
            ),

            SizedBox(height: h * 0.02),

            // Traveler Chips (same concept)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                children: const [
                  Chip(label: Text("Solo Travel")),
                  SizedBox(height: 10),
                  Chip(label: Text("Family Trip")),
                  SizedBox(height: 10),
                  Chip(label: Text("Couple Package")),
                ],
              ),
            ),

            SizedBox(height: h * 0.03),
          ],
        ),
      ),
    );
  }
}

/* ========================= ACTIVITY 3 ================================ */

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient Dashboard"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * 0.04), // responsive padding
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(w * 0.05),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                ),
              ),
              child: Text("Welcome to Doctor Finder App 👨‍⚕️\nFind your specialist easily",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: w * 0.045,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: h * 0.02),

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              child: ListTile(
                leading: const Icon(Icons.favorite, color: Colors.red),
                title: const Text("Cardiology"),
                subtitle: const Text("Heart specialist doctors"),
                trailing: const Icon(Icons.arrow_forward_ios),
                // tileColor: Colors.black12,
              ),
            ),
            SizedBox(height: h * 0.03),

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20), // card radius
              ),
              child: ListTile(
                leading: Icon(Icons.remove_red_eye, color: Colors.red,),
                title: Text("Ophthalmology"),
                subtitle: Text("Eye specialist doctors"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
            SizedBox(height: h * 0.02),

            /* ================================== Very Inportan Car ================================== */

            Card(
              elevation: 3,
              shadowColor: Colors.black12,
              margin: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),

              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),

                  gradient: LinearGradient(
                    colors: [Colors.white, Colors.blue.shade50],
                  ),
                ),

                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),

                  leading: Container(
                    height: 50,
                    width: 50,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),

                      border: Border.all(
                        color: Colors.blue,
                        width: 2,
                      ),

                      boxShadow: [ BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                      ],

                      image: const DecorationImage(
                        image: NetworkImage(
                          "https://static.vecteezy.com/system/resources/thumbnails/057/227/995/small/business-woman-in-suit-pointing-at-something-free-png.png",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),


                  title: const Text("Engineer Emu Chaudhary", style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  ),


                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),

                    child: Row(
                      children: [
                        Icon(Icons.school,
                          size: 18,
                          color: Colors.blue,
                        ),
                        SizedBox(width: 5),

                        Text("Kishoreganj Polytechnic Institute", style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                        ),
                      ],
                    ),
                  ),

                  trailing: Container(
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(50),
                    ),

                    child: const Icon(Icons.arrow_forward_ios,
                      size: 18,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
            ),


            SizedBox(height: h * 0.03),

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: const Icon(Icons.emergency, color: Colors.red),
                title: const Text("Emergency"),
                subtitle: const Text("Quick access to emergency services"),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            ),
            SizedBox(height: h * 0.03),

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: Icon(Icons.cookie, color: Colors.red),
                title: Text("Cook"),
                subtitle: Text("Every time cooking"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
            SizedBox(height: h * 0.03),

            /* =========================== Car follower ============================== */

            Card(
              elevation: 8,
              shadowColor: Colors.black12,
              margin: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),

              child: Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),

                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      Color(0xffF3F7FF),
                    ],
                  ),
                ),

                child: Row(
                  children: [
                    // Profile Image
                    Container(
                      height: 70,
                      width: 70,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),

                        border: Border.all(
                          color: Colors.blue.shade200,
                          width: 2,
                        ),

                        boxShadow: [ BoxShadow(
                          color: Colors.blue.withValues(alpha: 0.12),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                        ],

                        image: const DecorationImage(
                          image: NetworkImage(
                            "https://static.vecteezy.com/system/resources/thumbnails/057/227/995/small/business-woman-in-suit-pointing-at-something-free-png.png",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Engineer Emu Chaudhary", style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          ),
                          const SizedBox(height: 8),

                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),

                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: const Icon(Icons.school,
                                  size: 18,
                                  color: Colors.blue,
                                ),
                              ),
                              const SizedBox(width: 8),

                              const Expanded(
                                child: Text("Kishoreganj Polytechnic Institute", style: TextStyle (
                                  fontSize: 14,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              borderRadius: BorderRadius.circular(30),
                            ),

                            child: Text( "Available for Projects", style: TextStyle(
                              fontSize: 12,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Arrow Button
                    Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(16),

                        boxShadow: [ BoxShadow (
                          color: Colors.blue.withValues(alpha: 0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                        ],
                      ),

                      child: const Icon(Icons.arrow_forward,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: h * 0.2),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    foregroundColor: Colors.white,

                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.05,
                      vertical: h * 0.015,
                    ),
                  ),
                  icon: Icon(Icons.arrow_back),
                  label: Text("Go Back"),
                ),

                SizedBox(width: h * 0.01),

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const FourPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    foregroundColor: Colors.white,

                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.05,
                      vertical: h * 0.015,
                    ),
                  ),
                  label:Text("Go to Four Page"),
                  icon: Icon(Icons.arrow_forward),
                ),

              ],
            ) ,
          ],
        ),

      ),
    );
  }
}
/* ====================== ACTIVITY 4 =============================== */

class FourPage extends StatelessWidget {
  const FourPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Hospital Dashboard"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * 0.04),
        child: Column(
          children: [

            // ================= Welcome Card =================
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(w * 0.05),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(w * 0.05),
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.deepPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: w * 0.04,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: h * 0.01),

                  Text(
                    "Find specialist doctors and book appointments easily.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: w * 0.04,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: h * 0.03),

            // ================= Cardiology =================
            Card(
              elevation: 8,
              child: ListTile(
                leading: Container(
                  padding: EdgeInsets.all(w * 0.02),

                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.favorite, size: w * 0.05),
                ),

                title: Text("Cardiology",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: w * 0.04,
                  ),
                ),

                subtitle: Text("Heart specialist doctors",
                  style: TextStyle(fontSize: w * 0.035),
                ),

                trailing: Icon(Icons.arrow_forward_ios, size: w * 0.045),
                onTap: () {},
              ),
            ),

            Card(
              elevation: 8,
              child: ListTile(

                leading: Container(
                  padding: EdgeInsets.all(w * 0.02),

                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.medical_information,
                      color: Colors.blue, size: w * 0.05),
                ),

                title: Text("Medical Information", style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: w * 0.04)),
                subtitle: Text("Bangladesh all medical information"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {},
              ),
            ),

            SizedBox(height: h * 0.02),

            // ================= Neurology =================
            Card(
              elevation: 8,
              child: ListTile(
                leading: Container(
                  padding: EdgeInsets.all(w * 0.02),

                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.medical_services,
                      color: Colors.blue, size: w * 0.05),
                ),

                title: Text("Neurology",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: w * 0.04,
                  ),
                ),

                subtitle: Text("Brain specialist doctors", style: TextStyle(fontSize: w * 0.035),),
                trailing: Icon(Icons.arrow_forward_ios, size: w * 0.045),
                onTap: () {},
              ),
            ),

            SizedBox(height: h * 0.04),

            // ================= Buttons =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,

                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.05,
                      vertical: h * 0.015,
                    ),
                  ),
                  icon: Icon(Icons.arrow_back, size: w * 0.05),
                  label: Text("Back", style: TextStyle(fontSize: w * 0.04),
                  ),
                ),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.05,
                      vertical: h * 0.015,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (_) => FivePage()),
                    );
                  },
                  icon: Icon(Icons.arrow_forward, size: w * 0.05),
                  label: Text("Next", style: TextStyle(fontSize: w * 0.04),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
/* =================================== ACTIVITY 5 (drawer, endDrawer | Gesture event : onTap, onDoubleTap , onLongPress) ===================================== */

class FivePage extends StatelessWidget {
  const FivePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Drawer Page"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              accountName: const Text("Eng Ratul"),
              accountEmail: const Text("engratul2024@gmail.com"),
              currentAccountPicture: CircleAvatar(
                radius: w * 0.1,
                backgroundColor: Colors.green,
                child: Icon(Icons.person, size: w * 0.1, color: Colors.purple),
              ),
            ),

            Card(child: ListTile(
              leading: const Icon(Icons.phone, color: Colors.blue),
              title: const Text("My phone"),
              subtitle: const Text("Infinix SMART 6"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            )),

            const Divider(),

            Card(child: ListTile(
              leading: const Icon(Icons.sim_card, color: Colors.blue),
              title: const Text("SIM card and mobile network"),
              subtitle: const Text("Mobile data, Data settings"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            )),

            Card(child: ListTile(
              leading: const Icon(Icons.wifi, color: Colors.blue),
              title: const Text("Wi-Fi"),
              subtitle: const Text("Engratul"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            )),

            Card(child: ListTile(
              leading: const Icon(Icons.wifi_tethering, color: Colors.blue),
              title: const Text("Hotspot & tethering"),
              subtitle: const Text("off"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            )),

            Card(child: ListTile(
              leading: const Icon(Icons.settings, color: Colors.blue),
              title: const Text("Settings"),
              subtitle: const Text("settings page"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            )),

            Card(
                child: ListTile(
                  leading: const Icon(Icons.bluetooth, color: Colors.blue),
                  title: const Text("Bluetooth"),
                  subtitle: const Text("On"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {},
                )),

            Card(
                child: ListTile(
                  leading: const Icon(Icons.notifications, color: Colors.blue),
                  title: const Text("Notifications"),
                  subtitle: const Text("App notifications settings"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {},
                )),

            Card(
                child: ListTile(
                  leading: const Icon(Icons.security, color: Colors.blue),
                  title: const Text("Security"),
                  subtitle: const Text("Password, fingerprint"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {},
                )),
          ],
        ),
      ),

      endDrawer: Drawer(),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * 0.04),
        child: Column(
          children: [

            Container(
              height: h * 0.12,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Colors.orange, Colors.teal],
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                "Student List",
                style: TextStyle(
                  fontSize: w * 0.055,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: h * 0.03),

            Card(
              child: ListTile(
                contentPadding: EdgeInsets.all(w * 0.03),
                leading: CircleAvatar(
                  radius: w * 0.08,
                  backgroundImage: const NetworkImage(
                    "https://c8.alamy.com/comp/2JJKFPE/free-beautiful-handsome-boy-pictures-download-smart-boy-attitude-stock-images-on-alamy-2JJKFPE.jpg",
                  ),
                ),
                title: Text("Dr. Ratul Chaudhary",
                  style: TextStyle(fontSize: w * 0.045, fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Computer Science and Technology"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {},
              ),
            ),

            SizedBox(height: h * 0.02),

            Card(
              child: ListTile(
                contentPadding: EdgeInsets.all(w * 0.03),
                leading: CircleAvatar(
                  radius: w * 0.08,
                  backgroundImage: const NetworkImage(
                    "https://static.vecteezy.com/system/resources/thumbnails/057/227/995/small/business-woman-in-suit-pointing-at-something-free-png.png",
                  ),
                ),
                title: Text("Mahmuda Akter Emu",
                  style: TextStyle(fontSize: w * 0.045, fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Kishoreganj Polytechnic Institute"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {},
              ),
            ),
            SizedBox(height: h * 0.02),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(w * 0.4, h * 0.08),
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.white,
                elevation: 10,
              ),
              child: const Text("Go Back"),
            ),

            SizedBox(height: h * 0.02),

            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(text: 'Already have an account? ', style: TextStyle(color: Colors.grey),),
                  TextSpan(text: 'Sign In', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),),
                ],
              ),
            ),
            SizedBox(height: h * 0.02),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ImagePage()));
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(w * 0.4, h * 0.08),
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
              child: Text("Go Image Page"),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
          BottomNavigationBarItem(icon: Icon(Icons.camera), label: "Camera"),
        ],
      ),
    );
  }
}
/* ============================ IMAGE PAGE ACTIVITY ==================================*/

class ImagePage extends StatelessWidget {
  const ImagePage ({super.key});

  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;
    return Scaffold(
/* ================ AppBar Section ================ */
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Delete Icon Click")),
            );
          },
          icon: Icon(Icons.delete),
          color: Colors.white,
        ),

        title: Text("Travel App"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,

        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Share Icon Click"),
                ),
              );
            },
            icon: Icon(Icons.share),
            color: Colors.white,
          ),
        ],
      ),

/* ================= body Section ================== */
      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * 0.02), // all screen item ar padding

        child: Column(
          children: [
            /* --------------- FIRST CONTAINER ------------*/
            Container(
              height: h * 0.40,
              width: double.infinity,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                image: DecorationImage(
                  image: NetworkImage("https://images.unsplash.com/photo-1506744038136-46273834b3fb"),
                  fit: BoxFit.cover,
                ),
              ),

              child: Container(
                padding: EdgeInsets.all(18),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.black.withValues(alpha: 0.4),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,

                  children: [
                    /* --------- right side colum --------- */
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Beautiful Bangladesh",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: w * 0.05,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: h * 0.01),
                        Row(
                          children: [
                            Icon(Icons.location_on,
                              color: Colors.red,
                              size: h * 0.03,
                            ),
                            Text(
                              "Kishoreganj, Dhaka",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: h * 0.01),

                        Text(
                          "Explore natural beauty and \n enjoy your vacation.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: h * 0.02),

                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.explore),
                          label: Text("Explore"),
                        ),
                        SizedBox(height: h * 0.01),

                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.food_bank),
                          label: Text("Food Bank"),
                        ),
                      ],
                    ),
                    /* --------- left side column ---------- */
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),

                          decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              shape: BoxShape.circle
                          ),
                          child: Icon(
                            Icons.favorite,
                            color: Colors.pink,
                          ),
                        ),
                        SizedBox(height: h * 0.02),

                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.people,
                            color: Colors.red,
                          ),
                        ),
                        SizedBox(height: h * 0.02),

                        Container(
                          padding: EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.policy,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: h * 0.02),

                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Already account?",
                                style: TextStyle(
                                  color: Colors.blue,
                                ),
                              ),

                              TextSpan(
                                text: "SignIn",
                                style: TextStyle(
                                  color: Colors.orange,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
              child: Text("Back Page"),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white
              ),
              child: Text("Go First Page"),
            ),
          ],
        ),
      ),
    );
  }
}
