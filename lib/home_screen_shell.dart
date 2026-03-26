import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'code_tab.dart';
import 'library_tab.dart';
import 'quiz_tab.dart';

class HomeScreenShell extends StatefulWidget {
  const HomeScreenShell({super.key});

  @override
  State<HomeScreenShell> createState() => _HomeScreenShellState();
}

class _HomeScreenShellState extends State<HomeScreenShell> {
  int _currentIndex = 1;

  static const List<Widget> _pages = <Widget>[
    HomeTab(),
    CodeTab(),
    LibraryTab(),
    QuizTab(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF040D25).withOpacity(0.95),
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 14,
              backgroundColor: Colors.transparent,
              backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida/ADBb0uhq3lzZNJvMuwlofDVZk3cq6AwUEh5ThWHrtBuoZ6f9u82nh5rdwhi1pJvHhCSU_nh4Yc6UlCCQZ--iZz2AlFSlaiJfFz550v9gKF2rVQwYigeiTPnQUpcvndFelBUnD8TyaaHHWpKi6Qg2L87b2Kq4Pqtk4gG_CQdcdmeonWBDdmUN0fkDDjGDgZ3_2QlvaSezeAfLmiHlgHUBMJmOq9NLr9PSMh32EWneMjJoEgeOMh-C9dFwRYzdXteMddeswGYvv8hTljUMwQ'),
            ),
            const SizedBox(width: 10),
            const Text(
              'CompuInglés',
              style: TextStyle(
                color: Color(0xFFFFD700),
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, color: Color(0xFFDEE5FF)),
            onPressed: () {},
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF07122D),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onItemTapped,
          backgroundColor: const Color(0xFF07122D),
          selectedItemColor: const Color(0xFFFFD700),
          unselectedItemColor: const Color(0xFFDEE5FF).withOpacity(0.6),
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.code),
              label: 'Code',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book),
              label: 'Library',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.extension),
              label: 'Quiz',
            ),
          ],
        ),
      ),
    );
  }
}
