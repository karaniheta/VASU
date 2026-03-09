import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'home_screen.dart'; // Ensure you import your HomeScreen file

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final TextEditingController _searchController = TextEditingController();

  
  void _handleSearch(String query) {
    if (query.trim().isEmpty) return;

   
    String cleanWord = query.toLowerCase().trim().replaceAll(RegExp(r'[^a-z0-9]'), '');
    
   
    _show3DModelSheet(context, cleanWord);
  }

  void _show3DModelSheet(BuildContext context, String molecule) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(molecule.toUpperCase(), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xff7A1E1E))),
            ),
            Expanded(
              child: ModelViewer(
                key: ValueKey(molecule),
                src: 'https://my-fastapi-models.vercel.app/search/$molecule',
                alt: "3D model",
                ar: true,
                autoRotate: true,
                cameraControls: true,
                backgroundColor: const Color(0xffFAF6F0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAF6F0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Color(0xff4A1D1D)),
                  onPressed: () {
                    
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  }, 
                ),
                const Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.only(right: 40), 
                      child: Text(
                        "Courses",
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xff4A1D1D)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

           
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: TextField(
                controller: _searchController,
                onSubmitted: _handleSearch, 
                decoration: const InputDecoration(
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 20),

            
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryChip("All", isActive: true),
                  _buildCategoryChip("My Courses"),
                  _buildCategoryChip("New"),
                  _buildCategoryChip("Popular"),
                ],
              ),
            ),
            const SizedBox(height: 25),

            
            _buildFeaturedCard(),

            const SizedBox(height: 20),

            
            Row(
              children: [
                Expanded(child: _buildSubjectCard("Mathematics: Algebra Basics", Icons.functions, const Color(0xffF2A93B))),
                const SizedBox(width: 15),
                Expanded(child: _buildSubjectCard("Chemistry: Basics", Icons.science_outlined, const Color(0xffF2A93B))),
              ],
            ),
            const SizedBox(height: 15),
            _buildWideCard("Chemistry: Chemical Reactions", Icons.biotech, const Color(0xffD33939)),
            const SizedBox(height: 15),
            _buildWideCard("History World I", Icons.menu_book, const Color(0xffD33939)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xffD33939) : const Color(0xffF9E8D9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(color: isActive ? Colors.white : Colors.black87, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildFeaturedCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xffD33939), borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Physics: Chapter 3 - Motion & Forces",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Icon(Icons.rocket_launch, color: Colors.white, size: 40),
            ],
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(value: 0.6, backgroundColor: Colors.white24, color: Colors.orange.shade400, minHeight: 6),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("60% Complete", style: TextStyle(color: Colors.white70)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(color: const Color(0xffF2A93B), borderRadius: BorderRadius.circular(10)),
                child: const Text("Resume", style: TextStyle(fontWeight: FontWeight.bold)),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSubjectCard(String title, IconData icon, Color color) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: Colors.white, size: 40),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildWideCard(String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 40),
          const SizedBox(width: 20),
          Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))),
          const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 18),
        ],
      ),
    );
  }
}