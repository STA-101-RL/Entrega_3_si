import 'package:flutter/material.dart';
import 'home.dart';
import 'profile.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 195, 20, 50),
                  Color.fromARGB(255, 36, 11, 54),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              image: DecorationImage(
                image: AssetImage("assets/Neon.jpg"),
                fit: BoxFit.cover,
                opacity: 0.3,
              ),
            ),
          ),
          title: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
                child: Text(
                  "Inicio",
                  style: TextStyle(
                    fontFamily: 'Futura Bond Italic',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: selectedIndex == 0
                        ? const Color.fromARGB(255, 157, 168, 0)
                        : const Color.fromARGB(255, 0, 0, 0),
                    shadows: const [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 2,
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
                child: Text(
                  "¿Quiénes somos?",
                  style: TextStyle(
                    fontFamily: 'Futura Bond Italic',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: selectedIndex == 1
                        ? const Color.fromARGB(255, 157, 168, 0)
                        : const Color.fromARGB(255, 157, 168, 0),
                    shadows: const [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 2,
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              const Text(
                "ROCKET LEAGUE FANDOM",
                style: TextStyle(
                  fontFamily: 'Futura Bond Italic',
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      offset: Offset(2, 2),
                      blurRadius: 6,
                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
          actions: <Widget>[
            IconButton(
              icon: const Icon(Icons.add_alert,
                  color: Color.fromARGB(255, 255, 255, 255)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.tune, color: Color.fromARGB(255, 255, 255, 255)),
              onPressed: () {},
            ),
          ],
        ),
/////////////////// DRAWER ///////////////////
        drawer: Drawer(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 36, 11, 54),
                  Color.fromARGB(255, 90, 24, 154),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const UserAccountsDrawerHeader(
                  accountName: Text("STA-101"),
                  accountEmail: Text("sta101.rl@gmail.com"),
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: AssetImage("assets/RL.png"),
                  ),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 54, 10, 98),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home, color: Colors.white),
                  title: const Text(
                    "Inicio",
                    style: TextStyle(color: Colors.white),
                  ),
                  selected: selectedIndex == 0,
                  selectedTileColor: Colors.white24,
                  onTap: () {
                    setState(() {
                      selectedIndex = 0;
                    });
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.tune, color: Colors.white),
                  title: const Text(
                    "Configuración",
                    style: TextStyle(color: Colors.white),
                  ),
                  selected: selectedIndex == 1,
                  selectedTileColor: Colors.white24,
                  onTap: () {
                    setState(() {
                      selectedIndex = 1;
                    });
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),

        body: _pages[selectedIndex],
      ),
    );
  }
}
