import 'package:flutter/material.dart';

void main() {
  runApp(const ManCityApp());
}

class ManCityApp extends StatelessWidget {
  const ManCityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manchester City',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6CABDD),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    SquadScreen(),
    FixturesScreen(),
  ];

  void onTabTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTabTapped,
        selectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Squad'),
          BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: 'Fixtures'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int fans = 0;

  void increaseFans() {
    setState(() {
      fans++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manchester City'),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6CABDD), Color(0xFF4A90C2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.sports_soccer, size: 120, color: Colors.white),
              const SizedBox(height: 20),
              const Text(
                'Welcome to Manchester City',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 30),
              Text(
                'City Fans Joined: $fans',
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: increaseFans,
                child: const Text('Join City'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SquadScreen extends StatelessWidget {
  const SquadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final goalkeepers = [
      {'name': 'Gianluigi Donnarumma', 'number': '25', 'country': 'Italy', 'position': 'Goalkeeper'},
      {'name': 'Marcus Bettinelli', 'number': '13', 'country': 'England', 'position': 'Goalkeeper'},
      {'name': 'James Trafford', 'number': '1', 'country': 'England', 'position': 'Goalkeeper'},
    ];

    final defenders = [
      {'name': 'Rayan Ait Nouri', 'number': '21', 'country': 'Algeria', 'position': 'Defender'},
      {'name': 'Manuel Akanji', 'number': '25', 'country': 'Switzerland', 'position': 'Defender'},
      {'name': 'Nathan Ake', 'number': '6', 'country': 'Netherlands', 'position': 'Defender'},
      {'name': 'Ruben Dias', 'number': '3', 'country': 'Portugal', 'position': 'Defender'},
      {'name': 'Marc Guehi', 'number': '15', 'country': 'England', 'position': 'Defender'},
      {'name': 'Josko Gvardiol', 'number': '24', 'country': 'Croatia', 'position': 'Defender'},
      {'name': 'Abdukodir Khusanov', 'number': '45', 'country': 'Uzbekistan', 'position': 'Defender'},
      {'name': 'Rico Lewis', 'number': '82', 'country': 'England', 'position': 'Defender'},
      {'name': 'Vitor Reis', 'number': '22', 'country': 'Brazil', 'position': 'Defender'},
      {'name': 'John Stones', 'number': '5', 'country': 'England', 'position': 'Defender'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Squad'), centerTitle: true),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('Goalkeepers', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          ...goalkeepers.map((p) => PlayerTile(player: p)),

          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('Defenders', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          ...defenders.map((p) => PlayerTile(player: p)),
        ],
      ),
    );
  }
}

class PlayerTile extends StatelessWidget {
  final Map<String, String> player;

  const PlayerTile({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: const Icon(Icons.person),
        title: Text(player['name']!),
        subtitle: Text('${player['position']} • #${player['number']}'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PlayerDetailScreen(player: player),
            ),
          );
        },
      ),
    );
  }
}

class PlayerDetailScreen extends StatelessWidget {
  final Map<String, String> player;

  const PlayerDetailScreen({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(player['name']!), centerTitle: true),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person, size: 80),
                const SizedBox(height: 20),
                Text(player['name']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text('Position: ${player['position']}'),
                Text('Number: ${player['number']}'),
                Text('Country: ${player['country']}'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FixturesScreen extends StatelessWidget {
  const FixturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fixtures = [
      {'date': 'Sunday 8 February', 'competition': 'Premier League', 'home': 'Liverpool', 'away': 'Manchester City', 'time': '16:30'},
      {'date': 'Wednesday 11 February', 'competition': 'Premier League', 'home': 'Manchester City', 'away': 'Fulham', 'time': '19:30'},
      {'date': 'Saturday 14 February', 'competition': 'FA Cup - 4th Round', 'home': 'Manchester City', 'away': 'Salford City', 'time': '15:00'},
      {'date': 'Saturday 21 February', 'competition': 'Premier League', 'home': 'Manchester City', 'away': 'Newcastle United', 'time': '20:00'},
      {'date': 'Saturday 28 February', 'competition': 'Premier League', 'home': 'Leeds United', 'away': 'Manchester City', 'time': '17:30'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Fixtures'), centerTitle: true),
      body: ListView.builder(
        itemCount: fixtures.length,
        itemBuilder: (context, index) {
          final match = fixtures[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(match['date']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(match['competition']!),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(match['home']!, style: const TextStyle(fontWeight: FontWeight.bold))),
                      Text(match['time']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                      Expanded(child: Text(match['away']!, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold))),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
