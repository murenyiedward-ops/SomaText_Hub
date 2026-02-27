import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart'; // Uncomment after setup

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(); // Initialize SomaText Backend
  runApp(SomaTextHub());
}

class SomaTextHub extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SomaText Education Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Color(0xFFF4F7F6),
        fontFamily: 'Ubuntu', // Professional & clean
      ),
      home: AuthWrapper(),
    );
  }
}

// --- GATEKEEPER: AUTH WRAPPER ---
class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Logic: If user is Teacher -> TeacherHub, Else -> StudentDashboard
    bool isTeacher = true; // Placeholder for Firebase Auth logic
    return isTeacher ? TeacherNavigation() : StudentNavigation();
  }
}

// --- TEACHER NAVIGATION ---
class TeacherNavigation extends StatefulWidget {
  @override
  _TeacherNavigationState createState() => _TeacherNavigationState();
}

class _TeacherNavigationState extends State<TeacherNavigation> {
  int _index = 0;
  final List<Widget> _screens = [TeacherHome(), MarkingQueue(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SomaText: Teacher Hub")),
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.draw), label: 'Marking'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// --- STUDENT NAVIGATION ---
class StudentNavigation extends StatefulWidget {
  @override
  _StudentNavigationState createState() => _StudentNavigationState();
}

class _StudentNavigationState extends State<StudentNavigation> {
  int _index = 0;
  final List<Widget> _screens = [LibraryHome(), QuizCenter(), AssignmentUpload()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SomaText: Student Hub")),
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Soma'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Practice'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud_upload), label: 'Submit'),
        ],
      ),
    );
  }
}

// --- PLACEHOLDER UI WIDGETS ---
class TeacherHome extends StatelessWidget { @override Widget build(BuildContext context) => Center(child: Text("Teacher Dashboard")); }
class MarkingQueue extends StatelessWidget { @override Widget build(BuildContext context) => Center(child: Text("Active Submissions to Mark")); }
class LibraryHome extends StatelessWidget { @override Widget build(BuildContext context) => Center(child: Text("Visual Biology & Math Lessons")); }
class QuizCenter extends StatelessWidget { @override Widget build(BuildContext context) => Center(child: Text("Night Practice Quizzes")); }
class AssignmentUpload extends StatelessWidget { @override Widget build(BuildContext context) => Center(child: Text("Capture & Upload Work")); }
class ProfilePage extends StatelessWidget { @override Widget build(BuildContext context) => Center(child: Text("User Profile")); }
