import 'package:eyes/complaint.dart';
import 'package:eyes/imageuplad.dart';
import 'package:eyes/predictionview.dart';
import 'package:eyes/ufeedback.dart';
import 'package:eyes/ulogin.dart';
import 'package:flutter/material.dart';

class Hm extends StatefulWidget {
  const Hm({Key? key}) : super(key: key);

  @override
  State<Hm> createState() => _HmState();
}

class _HmState extends State<Hm> {
  int _selectedIndex = 0;

  final List<_PageItem> items = [
    _PageItem(Icons.home, 'Home', const HomeScreen()),
    // _PageItem(Icons.upload_file, 'Upload', const uploadimg()),
    _PageItem(Icons.batch_prediction, 'Prediction', const PredictionPage()),
    _PageItem(Icons.feedback, 'Feedback', Feedbk()),
    _PageItem(Icons.report_problem_outlined, 'Complaint', const ComplaintUser()),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6F9),

      // ✅ Drawer automatically shows hamburger icon on AppBar
      drawer: Drawer(
        backgroundColor: const Color(0xFF004B6B),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF003B55),
              ),
              child: Center(
                child: Text(
                  'User Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

           

           

            ListTile(
              leading: const Icon(Icons.logout_outlined, color: Colors.redAccent),
              title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logged out successfully')),
                );
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: const Color(0xFF004B6B),
        elevation: 6,
        centerTitle: true,
       
        title: Text(
          items[_selectedIndex].label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
      ),

      body: SafeArea(
        child: items[_selectedIndex].page,
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF003B55),
        selectedItemColor: const Color(0xFFFFC107),
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: items
            .map(
              (item) => BottomNavigationBarItem(
                icon: Icon(item.icon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

/// 🟣 Home screen with image cards and descriptions
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> imageData = const [
    {
      'url':
          'https://www.researchgate.net/publication/323352569/figure/fig2/AS:734461268328448@1552120620138/Standard-components-of-conventional-binocular-indirect-ophthalmoscope-BIO.png',
      'desc': 'Binocular Indirect Ophthalmoscope — used for retinal examination.',
    },
    {
      'url':
          'https://tse2.mm.bing.net/th/id/OIP.HiwMyDwPoaIWOj95ztHZOAHaD8?w=540&h=288&rs=1&pid=ImgDetMain&o=7&rm=3',
      'desc': 'Retinal imaging system capturing detailed fundus photographs.',
    },
    {
      'url':
          'https://tse1.mm.bing.net/th/id/OIP.hA3Lwu05dwIaXfu6RKF6EQHaEf?rs=1&pid=ImgDetMain&o=7&rm=3',
      'desc': 'Slit-lamp biomicroscope — essential for eye structure analysis.',
    },
    {
      'url':
          'https://th.bing.com/th/id/R.f294c3fd1c1e268951a113a815939000?rik=fh93%2b9XUNXTt3g&riu=http%3a%2f%2falternativeculture.com%2fclip_image008.jpg&ehk=%2b4aBTSlC0bTHRwsg5gYLHzzGGCzO3Dsu%2fyloQmpygek%3d&risl=&pid=ImgRaw&r=0',
      'desc': 'Early eye examination tools used in optical diagnostics.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: imageData.length,
      itemBuilder: (context, index) {
        final data = imageData[index];
        return Card(
          elevation: 6,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadowColor: Colors.black12,
          color: Colors.white,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  data['url']!,
                  fit: BoxFit.cover,
                  height: 200,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const SizedBox(
                      height: 200,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF004B6B),
                        ),
                      ),
                    );
                  },
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  color: const Color(0xFFE6F0F4),
                  child: Text(
                    data['desc']!,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color(0xFF004B6B),
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Helper class for navigation items
class _PageItem {
  final IconData icon;
  final String label;
  final Widget page;

  const _PageItem(this.icon, this.label, this.page);
}
