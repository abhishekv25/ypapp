import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ypgurukul/pages/auth/Logout.dart';
import 'package:ypgurukul/pages/profile.dart';
import 'package:ypgurukul/pages/results_page.dart';
import 'package:ypgurukul/pages/schedule_page.dart';
import '../services/firestore_service.dart';
import 'attendance_wrapper.dart';
import 'notes_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔷 Header Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: Color(0xFFE3F2FD),
                    child: Icon(Icons.school_rounded,
                        color: Colors.blue, size: 30),
                  ),
                  const Text(
                    "YP Gurukul",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications_none_rounded,
                        color: Colors.black54),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // 👋 Welcome Section
              const Text(
                "Welcome Back 👋",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey),
              ),
              const SizedBox(height: 4),
              const Text(
                "Check Your Daily Progress !",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 28),


              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _menuTile(
                    icon: Icons.check_circle_rounded,
                    title: "Attendance",
                    color: Colors.orangeAccent,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AttendancePageWrapper()),
                      );
                    },
                  ),
                  _menuTile(
                    icon: Icons.note_rounded,
                    title: "Notes",
                    color: Colors.lightBlueAccent,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const NotesPageWrapper()),
                      );
                    },
                  ),
                  _menuTile(
                    icon: Icons.calendar_today_rounded,
                    title: "Schedule",
                    color: Colors.greenAccent,
                    onTap: () {
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>SchedulePage()) );
                    },
                  ),
                  _menuTile(
                    icon: Icons.bar_chart_rounded,
                    title: "Results",
                    color: Colors.purpleAccent,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultsPage()));
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),


              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.lightBlueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(
                      child: Text(
                        "Don't forget to check your daily assignments!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    IconButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                    }, icon: const Icon(Icons.arrow_forward_ios))
                  ],
                ),
              ),
            ],
          ),
        ),
      ),


      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index){
          setState(() {
            if(index==1){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>profile()));
            }
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 5,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings_rounded),
            label: 'Settings',

          ),
        ],
      ),
    );
  }


  Widget _menuTile({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 34, color: color),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class NotesPageWrapper extends StatelessWidget {
  const NotesPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirestoreService>(context, listen: false);

    return Scaffold(

      body: NotesPage(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => showDialog(
          context: context,
          builder: (_) => AddNoteDialog(),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
