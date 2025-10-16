import 'package:flutter/material.dart';

void main() {
  runApp(const TravelGuideApp());
}

class TravelGuideApp extends StatelessWidget {
  const TravelGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Guide',
      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: true),
      home: const MainScaffold(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ListScreen(),
    AboutScreen(),
  ];

  final List<String> _titles = ['Travel Guide', 'Destinations', 'About'];

  void _onSelect(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.of(context).maybePop(); // close drawer if open
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: Colors.teal),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400&q=80',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'TravelGuideApp',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Explore the world',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Home'),
                selected: _selectedIndex == 0,
                onTap: () => _onSelect(0),
              ),
              ListTile(
                leading: const Icon(Icons.list),
                title: const Text('List'),
                selected: _selectedIndex == 1,
                onTap: () => _onSelect(1),
              ),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('About'),
                selected: _selectedIndex == 2,
                onTap: () => _onSelect(2),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  'Made for Riphah - Assignment #2',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(child: _screens[_selectedIndex]),
    );
  }
}

/* ----------------------------- Home Screen ----------------------------- */
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _destination = '';
  final TextEditingController _controller = TextEditingController();

  void _showSnack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Travel image:
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=1600&q=80',
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          const SizedBox(height: 12),

          // Welcome container:
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Welcome to TravelGuideApp! Find destinations, explore landmarks, and plan your next trip.',
              style: TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 12),

          // RichText slogan:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: RichText(
              text: TextSpan(
                text: 'Explore ',
                style: const TextStyle(fontSize: 20, color: Colors.black87),
                children: [
                  TextSpan(
                    text: 'the World ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade700,
                    ),
                  ),
                  const TextSpan(text: 'with '),
                  TextSpan(
                    text: 'Us!',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // TextField:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter a destination',
                hintText: 'e.g., Paris, Tokyo, Karachi',
              ),
              onChanged: (v) => setState(() => _destination = v),
            ),
          ),
          const SizedBox(height: 12),

          // Buttons:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_destination.trim().isEmpty) {
                        _showSnack('Please type a destination first.');
                      } else {
                        _showSnack('Searching for "$_destination"...');
                      }
                    },
                    child: const Text('Search'),
                  ),
                ),
                const SizedBox(width: 12),
                TextButton(
                  onPressed: () {
                    _controller.clear();
                    setState(() => _destination = '');
                    _showSnack('Input cleared.');
                  },
                  child: const Text('Clear'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Small feature list:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: const [
                ListTile(
                  dense: true,
                  leading: Icon(Icons.place),
                  title: Text('Discover popular destinations'),
                ),
                ListTile(
                  dense: true,
                  leading: Icon(Icons.photo),
                  title: Text('View famous landmarks'),
                ),
                ListTile(
                  dense: true,
                  leading: Icon(Icons.book),
                  title: Text('Save your favorites'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

/* ------------------------------ List Screen ---------------------------- */
class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  static final List<Map<String, String>> destinations = [
    {'name': 'Paris, France', 'desc': 'City of lights and the Eiffel Tower.'},
    {
      'name': 'Tokyo, Japan',
      'desc': 'A mix of tradition and ultra-modern life.',
    },
    {'name': 'New York, USA', 'desc': 'The city that never sleeps.'},
    {'name': 'Istanbul, Turkey', 'desc': 'Where East meets West.'},
    {'name': 'Dubai, UAE', 'desc': 'Futuristic skyline and desert adventures.'},
    {
      'name': 'Lahore, Pakistan',
      'desc': 'Rich history, food, and cultural bazaars.',
    },
    {'name': 'Sydney, Australia', 'desc': 'Opera House and beautiful beaches.'},
    {'name': 'Rome, Italy', 'desc': 'Ancient ruins and superb cuisine.'},
    {
      'name': 'Cairo, Egypt',
      'desc': 'Home of the Pyramids and ancient history.',
    },
    {
      'name': 'Rio de Janeiro, Brazil',
      'desc': 'Famous for beaches and Carnival.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      itemCount: destinations.length,
      itemBuilder: (context, index) {
        final d = destinations[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(_thumbnailFor(d['name']!)),
            ),
            title: Text(d['name']!),
            subtitle: Text(d['desc']!),
            trailing: IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selected ${d['name']}')),
                );
              },
            ),
          ),
        );
      },
    );
  }

  // small helper picks a representative image from unsplash by query:
  static String _thumbnailFor(String name) {
    final q = Uri.encodeComponent(name.split(',').first);
    return 'https://images.unsplash.com/photo-1558981403-c5a0b1d6a95b?q=80&w=200&auto=format&fit=crop&ixlib=rb-4.0.3&crop=faces&sat=-100&bg=fff&fm=jpg&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fHx8';
  }
}

/* ------------------------------ About Screen --------------------------- */
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static final List<Map<String, String>> landmarks = [
    {
      'title': 'Eiffel Tower',
      'image':
          'https://images.unsplash.com/photo-1543349681-7d8f28d9b420?w=1000&q=80',
    },
    {
      'title': 'Great Wall',
      'image':
          'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=1000&q=80',
    },
    {
      'title': 'Colosseum',
      'image':
          'https://images.unsplash.com/photo-1508182310851-4c2b2c8a2d9a?w=1000&q=80',
    },
    {
      'title': 'Statue of Liberty',
      'image':
          'https://images.unsplash.com/photo-1503746237317-39f3e8b9a2b8?w=1000&q=80',
    },
    {
      'title': 'Taj Mahal',
      'image':
          'https://images.unsplash.com/photo-1505635764705-9f70e43f8b3d?w=1000&q=80',
    },
    {
      'title': 'Sydney Opera',
      'image':
          'https://images.unsplash.com/photo-1508057198894-247b23fe5ade?w=1000&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        itemCount: landmarks.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columns
          childAspectRatio: 0.9,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          final item = landmarks[index];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.network(item['image']!, fit: BoxFit.cover),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 6,
                  ),
                  child: Text(
                    item['title']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
