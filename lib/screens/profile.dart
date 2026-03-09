import 'package:flutter/material.dart';
import 'package:vasu/widgets/bottom_nav.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryRed = Color(0xff7A1E1E);
    const Color accentOrange = Color(0xffF2A93B);
    const Color bgColor = Color(0xffFAF6F0);
    const Color cardBg = Color(0xffF9E8D9);

    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            const Center(
              child: Text(
                "Profile",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primaryRed,
                ),
              ),
            ),
            const SizedBox(height: 30),

          
            Row(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: accentOrange,
                  child: const Icon(Icons.person, size: 60, color: Colors.white),
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Alex Johnson",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: primaryRed,
                      ),
                    ),
                    Text(
                      "9th Grade Student",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40),

          
            const Text(
              "Account",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            _buildAccountRow(Icons.edit_document, "Edit Profile", "Terms & Services", cardBg),
            const SizedBox(height: 10),
            _buildAccountRow(Icons.lock_reset, "Change Password", "Notification Settings", cardBg),
            
            const SizedBox(height: 30),

           
            const Text(
              "Weekly Study Hours",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            _buildStudyBar(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("M", style: TextStyle(color: Colors.grey)),
                Text("T", style: TextStyle(color: Colors.grey)),
                Text("W", style: TextStyle(color: Colors.grey)),
                Text("T", style: TextStyle(color: Colors.grey)),
                Text("F", style: TextStyle(color: Colors.grey)),
                Text("S", style: TextStyle(color: Colors.grey)),
                Text("S", style: TextStyle(color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 30),

           
            const Text(
              "Progress",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    "Achievements:",
                    "15 Badges",
                    Icons.location_on_outlined,
                    accentOrange,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildStatCard(
                    "Courses Completed:",
                    "5 Badges",
                    Icons.cast_for_education,
                    const Color(0xffD33939),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

          
            const Text(
              "Support",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("Help Center", style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline)),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 4),
    );
  }

 

  Widget _buildAccountRow(IconData icon, String title1, String title2, Color bg) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xffD33939)),
          const SizedBox(width: 10),
          Expanded(child: Text(title1, style: const TextStyle(fontWeight: FontWeight.w500))),
          Text(title2, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildStudyBar() {
    return Container(
      height: 12,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: 0.6, 
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xffD33939), Color(0xffF2A93B)]),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 15),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 13)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }
}